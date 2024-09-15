package cjgeohash

// public class LookupServiceSingleton
// {
// 	/** The single instance of the {@link LookupService}. */
// 	private static volatile let instance:LookupService

// 	/** The constant for the file name prefix. */
// 	private static let PREFIX:String = "GeoLiteCity";

// 	/** The Constant for the file name suffix. */
// 	private static final String SUFFIX = ".dat";

// 	/**
// 	 * Gets the single instance of the {@link LookupService}
// 	 *
// 	 * @return the single instance of the {@link LookupService}
// 	 *
// 	 * @throws IOException
// 	 *             Signals that an I/O exception has occurred.
// 	 */
// 	public static LookupService getInstance() throws IOException
// 	{
// 		if (instance == null)
// 		{
// 			synchronized (LookupServiceSingleton.class)
// 			{ // double check...
// 				if (instance == null)
// 				{
// 					File fileLocation = null;
// 					final InputStream is = ClassExtensions.getResourceAsStream(PREFIX + SUFFIX);
// 					fileLocation = inputStreamToFile(is);
// 					instance = new LookupService(fileLocation, LookupService.GEOIP_MEMORY_CACHE);
// 				}
// 			}
// 		}
// 		return instance;
// 	}

// 	/**
// 	 * Creates a temporary file from the given {@link InputStream} object. Note: the created
// 	 * temporary file from the given {@link InputStream} object will be deleted on finish of the
// 	 * application.
// 	 *
// 	 * @param inputStream
// 	 *            the {@link InputStream} object
// 	 * @return the temporary file from the given {@link InputStream} object
// 	 * @throws IOException
// 	 *             Signals that an I/O exception has occurred.
// 	 */
// 	private static File inputStreamToFile(final InputStream inputStream) throws IOException
// 	{
// 		final File tempFile = File.createTempFile(PREFIX, SUFFIX);
// 		tempFile.deleteOnExit();
// 		final FileOutputStream out = new FileOutputStream(tempFile);
// 		IOUtils.copy(inputStream, out);
// 		return tempFile;
// 	}

// 	/**
// 	 * Private constructor.
// 	 */
// 	private LookupServiceSingleton()
// 	{
// 	}

// }
