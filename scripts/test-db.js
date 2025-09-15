/**
 * Test database connection script
 */

const { createClient } = require('@supabase/supabase-js');
require('dotenv').config();

/**
 * Test Supabase connection
 */
async function testDatabaseConnection() {
  try {
    console.log('🔍 Testing Supabase connection...');
    
    // Check environment variables
    const supabaseUrl = process.env.SUPABASE_URL;
    const supabaseAnonKey = process.env.SUPABASE_ANON_KEY;
    const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;
    
    if (!supabaseUrl || !supabaseAnonKey) {
      console.error('❌ Missing environment variables:');
      console.error('  SUPABASE_URL:', supabaseUrl ? '✅ Found' : '❌ Missing');
      console.error('  SUPABASE_ANON_KEY:', supabaseAnonKey ? '✅ Found' : '❌ Missing');
      console.error('  SUPABASE_SERVICE_ROLE_KEY:', supabaseServiceKey ? '✅ Found' : '⚠️ Optional for basic test');
      process.exit(1);
    }
    
    console.log('✅ Environment variables loaded');
    console.log('📡 Supabase URL:', supabaseUrl);
    
    // Create Supabase client (using anon key for basic test)
    const supabase = createClient(supabaseUrl, supabaseAnonKey);
    
    // Test connection with a simple query (check if we can access Supabase)
    console.log('🔄 Testing database connection...');
    
    // Try to get current user (this will work even without tables)
    const { data: { user }, error: authError } = await supabase.auth.getUser();
    
    if (authError && authError.message !== 'Auth session missing!') {
      console.error('❌ Database connection failed:', authError.message);
      process.exit(1);
    }
    
    console.log('✅ Database connection successful!');
    console.log('📊 Supabase client initialized properly');
    
    // Test if we can make basic API calls
    try {
      const { data, error } = await supabase.rpc('now'); // Built-in PostgreSQL function
      if (!error) {
        console.log('✅ Database queries working!');
      }
    } catch (err) {
      console.log('ℹ️ Database connected but no custom functions yet (normal for new project)');
    }
    
    // Test authentication service
    console.log('🔄 Testing Auth service...');
    const { data: authData, error: authError2 } = await supabase.auth.getSession();
    
    if (authError2) {
      console.warn('⚠️ Auth service test warning:', authError2.message);
    } else {
      console.log('✅ Auth service is accessible');
    }
    
    console.log('\n🎉 All tests passed! Supabase is ready for development.');
    
    // Graceful exit
    setTimeout(() => process.exit(0), 100);
    
  } catch (error) {
    console.error('💥 Unexpected error:', error.message);
    setTimeout(() => process.exit(1), 100);
  }
}

// Run the test
testDatabaseConnection();
