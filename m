Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742181;
	b=33Rn8HHWcR7w17Y5BDsxTFjlyH063odd+8W3ht4ZOXHY2lkA6pnXMGWvge0vp65WPJBt
	 z8VUFk4pGhdTW6tbMXH6xpGhMR5ZG4jErTpsLO3PCADBibaoouTHe6A6v/+A5/GWQU4el
	 ovslFSdzOfcDyVt9AuMc3WKjkzFTJm0ar3J+ZTEcDoh/hITE28JG4anqc/TZVDrqqFWTX
	 tjd7xl3yF9BXuYdrac8mE7rz8sTYbTi4tqSQvJCLwFqn+lPFJDPxLLgVWYeEztHqWprOe
	 REXUGWu+Y+Ki8E1553vEDqw5AU6I9ppJ9QLiP/FnEeaYNMVQUxRgq9R8c1klZppi+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JAvHnmhY7NaxyITpv8dZuACeRtMTrOPh3x3pZJR2b6I=;
	b=jZlpVTvorf7dmDTVMyPd+tlx0/9aM+QFlqRVj7LUEn6B150FqqBBtQ6ROYoUf/4U+RaF
	 C3AYACohzoi6XBjMtLm0t97eSbKKSHIC41sdS3LSAmJRbCZ6ivBJRPZ29AzIMfPWBpBVn
	 PRCllTtNjbFTesE3S9MB1wsFRGkqtycNrcMyqFlE+3KhhhEjw6KjAQqKGIozQJEbLbJPD
	 JOtbibu8kht0NffEiWYURf5pWMgANvIv5u7rY1WpS0y0+vdNIoDSOTPoUoYhfjc4cwOgL
	 KcJwlADobc2hXn+FcDrhNsDunYUIipeJE6PY3ARO5tyXVLAYCJONorIVZyBVN5bgV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MT9A8CHl;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9AD606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MT9A8CHl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798742181; x=1830278181;
  h=date:from:to:cc:subject:message-id;
  bh=JAvHnmhY7NaxyITpv8dZuACeRtMTrOPh3x3pZJR2b6I=;
  b=MT9A8CHl/bkxjFR/IBgdPkIKHpysdKgAMDWWIfNGQzLIG0lBYX1SdMi5
   Bwpbv9eVmYEIxC1KL6IhfPUWnsr92xaw82FRS8fgXAx/OR838Nj7Qgs+s
   ITz6KHiyKNUi2WEVUBKTZTOrgYgwcZPcOOhUJwNC0ZTnLHa5PYSZqafsZ
   aPYGn90p9f31FWR+4iMNqKgjGBzdReVpbVoJZHJb7rgosZ3wlVgZxq/v9
   qQFsbxNwpWJxAZ2o297WP9hRD7i8H+AXBQATyIELmPf4/L953pPW1JXaz
   sdY65D2W4I7JgZgL1vMXfw08g3v4a2K5axar4LuRdtWx5+V9388Y9UPbL
   w==;
X-CSE-ConnectionGUID: 0nqUZaFPS/Oj+zaufUk/wA==
X-CSE-MsgGUID: n45LJdNQTQqNY1gbyprquw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7581445"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7581445"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:36:20 -0800
X-CSE-ConnectionGUID: XG3W0IiTTGq+ZBaKxr4+Zg==
X-CSE-MsgGUID: DKLJjc9lRdaAik6hkthKxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20989939"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 10:36:17 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjL0Z-000000000Xz-0Muu;
	Thu, 31 Dec 2026 18:36:15 +0000
Date: Thu, 31 Dec 2026 19:35:57 +0100
From: kernel test robot <lkp@intel.com>
To: David Jander <david@protonic.nl>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <Jonathan.Cameron@huawei.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 David Lechner <dlechner@baylibre.com>
Subject: drivers/iio/adc/ti-ads131m02.c:163:1-20:
 ads131m_tx_frame_unlocked() asserts &priv->lock is held but lacks
 __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
Message-ID: <20261231193501.ONU5Fsrt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 4aa91223fd6c9b9e6c73f9dc6ffb55cbf04df4ac iio: adc: Add TI ADS131M0x ADC driver
date:   1 year ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231193501.ONU5Fsrt-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4aa91223fd6c ("iio: adc: Add TI ADS131M0x ADC driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231193501.ONU5Fsrt-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/iio/adc/ti-ads131m02.c:163:1-20: ads131m_tx_frame_unlocked() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
>> drivers/iio/adc/ti-ads131m02.c:207:1-20: ads131m_check_status_crc_err() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
>> drivers/iio/adc/ti-ads131m02.c:249:1-20: ads131m_write_reg_unlocked() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
>> drivers/iio/adc/ti-ads131m02.c:331:1-20: ads131m_read_reg_unlocked() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
>> drivers/iio/adc/ti-ads131m02.c:414:1-20: ads131m_verify_output_crc() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)

vim +163 drivers/iio/adc/ti-ads131m02.c

   147	
   148	/**
   149	 * ads131m_tx_frame_unlocked - Sends a command frame with Input CRC
   150	 * @priv: Device private data structure.
   151	 * @command: The 16-bit command to send (e.g., NULL, RREG, RESET).
   152	 *
   153	 * This function sends a command in Word 0, and its calculated 16-bit
   154	 * CRC in Word 1, as required when Input CRC is enabled.
   155	 *
   156	 * Return: 0 on success, or a negative error code.
   157	 */
   158	static int ads131m_tx_frame_unlocked(struct ads131m_priv *priv, u32 command)
   159	{
   160		struct iio_dev *indio_dev = priv->indio_dev;
   161		u16 crc;
   162	
 > 163		lockdep_assert_held(&priv->lock);
   164	
   165		memset(priv->tx_buffer, 0, ADS131M_FRAME_BYTES(indio_dev->num_channels));
   166	
   167		/* Word 0: 16-bit command, MSB-aligned in 24-bit word */
   168		put_unaligned_be16(command, &priv->tx_buffer[0]);
   169	
   170		/* Word 1: Input CRC. Calculated over the 3 bytes of Word 0. */
   171		crc = crc_itu_t(0xffff, priv->tx_buffer, 3);
   172		put_unaligned_be16(crc, &priv->tx_buffer[3]);
   173	
   174		return spi_sync(priv->spi, &priv->msg);
   175	}
   176	
   177	/**
   178	 * ads131m_rx_frame_unlocked - Receives a full SPI data frame.
   179	 * @priv: Device private data structure.
   180	 *
   181	 * This function sends a NULL command (with its CRC) to clock out a
   182	 * full SPI frame from the device (e.g., response + channel data + CRC).
   183	 *
   184	 * Return: 0 on success, or a negative error code.
   185	 */
   186	static int ads131m_rx_frame_unlocked(struct ads131m_priv *priv)
   187	{
   188		return ads131m_tx_frame_unlocked(priv, ADS131M_CMD_NULL);
   189	}
   190	
   191	/**
   192	 * ads131m_check_status_crc_err - Checks for an Input CRC error.
   193	 * @priv: Device private data structure.
   194	 *
   195	 * Sends a NULL command to fetch the STATUS register and checks the
   196	 * CRC_ERR bit. This is used to verify the integrity of the previous
   197	 * command (like RREG or WREG).
   198	 *
   199	 * Return: 0 on success, -EIO if CRC_ERR bit is set.
   200	 */
   201	static int ads131m_check_status_crc_err(struct ads131m_priv *priv)
   202	{
   203		struct device *dev = &priv->spi->dev;
   204		u16 status;
   205		int ret;
   206	
 > 207		lockdep_assert_held(&priv->lock);
   208	
   209		ret = ads131m_rx_frame_unlocked(priv);
   210		if (ret < 0) {
   211			dev_err_ratelimited(dev,
   212					    "SPI error on STATUS read for CRC check\n");
   213			return ret;
   214		}
   215	
   216		status = get_unaligned_be16(&priv->rx_buffer[0]);
   217		if (status & ADS131M_STATUS_CRC_ERR) {
   218			dev_err_ratelimited(dev,
   219					    "Input CRC error reported in STATUS = 0x%04x\n",
   220					    status);
   221			return -EIO;
   222		}
   223	
   224		return 0;
   225	}
   226	
   227	/**
   228	 * ads131m_write_reg_unlocked - Writes a single register and verifies the ACK.
   229	 * @priv: Device private data structure.
   230	 * @reg: The 8-bit register address.
   231	 * @val: The 16-bit value to write.
   232	 *
   233	 * This function performs the full 3-cycle WREG operation with Input CRC:
   234	 * 1. (Cycle 1) Sends WREG command, data, and its calculated CRC.
   235	 * 2. (Cycle 2) Sends NULL+CRC to retrieve the response from Cycle 1.
   236	 * 3. Verifies the response is the correct ACK for the WREG.
   237	 * 4. (Cycle 3) Sends NULL+CRC to retrieve STATUS and check for CRC_ERR.
   238	 *
   239	 * Return: 0 on success, or a negative error code.
   240	 */
   241	static int ads131m_write_reg_unlocked(struct ads131m_priv *priv, u8 reg, u16 val)
   242	{
   243		struct iio_dev *indio_dev = priv->indio_dev;
   244		u16 command, expected_ack, response, crc;
   245		struct device *dev = &priv->spi->dev;
   246		int ret_crc_err = 0;
   247		int ret;
   248	
 > 249		lockdep_assert_held(&priv->lock);
   250	
   251		command = ADS131M_CMD_WREG(reg, 0); /* n = 0 for 1 register */
   252		/*
   253		 * Per Table 8-11, WREG response is: 010a aaaa ammm mmmm
   254		 * For 1 reg (n = 0 -> m = 0): 010a aaaa a000 0000 = 0x4000 | (reg << 7)
   255		 */
   256		expected_ack = 0x4000 | (reg << 7);
   257	
   258		/* Cycle 1: Send WREG Command + Data + Input CRC */
   259	
   260		memset(priv->tx_buffer, 0, ADS131M_FRAME_BYTES(indio_dev->num_channels));
   261	
   262		/* Word 0: WREG command, 1 reg (n = 0), MSB-aligned */
   263		put_unaligned_be16(command, &priv->tx_buffer[0]);
   264	
   265		/* Word 1: Data, MSB-aligned */
   266		put_unaligned_be16(val, &priv->tx_buffer[3]);
   267	
   268		/* Word 2: Input CRC. Calculated over Word 0 (Cmd) and Word 1 (Data). */
   269		crc = crc_itu_t(0xffff, priv->tx_buffer, 6);
   270		put_unaligned_be16(crc, &priv->tx_buffer[6]);
   271	
   272		/* Ignore the RX buffer (it's from the previous command) */
   273		ret = spi_sync(priv->spi, &priv->msg);
   274		if (ret < 0) {
   275			dev_err_ratelimited(dev, "SPI error on WREG (cycle 1)\n");
   276			return ret;
   277		}
   278	
   279		/* Cycle 2: Send NULL Command to get the WREG response */
   280		ret = ads131m_rx_frame_unlocked(priv);
   281		if (ret < 0) {
   282			dev_err_ratelimited(dev, "SPI error on WREG ACK (cycle 2)\n");
   283			return ret;
   284		}
   285	
   286		/*
   287		 * Response is in the first 2 bytes of the RX buffer
   288		 * (MSB-aligned 16-bit response)
   289		 */
   290		response = get_unaligned_be16(&priv->rx_buffer[0]);
   291		if (response != expected_ack) {
   292			dev_err_ratelimited(dev, "WREG(0x%02x) failed, expected ACK 0x%04x, got 0x%04x\n",
   293					    reg, expected_ack, response);
   294			ret_crc_err = -EIO;
   295			/*
   296			 * Don't return yet, still need to do Cycle 3 to clear
   297			 * any potential CRC_ERR flag from this failed command.
   298			 */
   299		}
   300	
   301		/*
   302		 * Cycle 3: Check STATUS for Input CRC error.
   303		 * This is necessary even if ACK was wrong, to clear the CRC_ERR flag.
   304		 */
   305		ret = ads131m_check_status_crc_err(priv);
   306		if (ret < 0)
   307			return ret;
   308	
   309		return ret_crc_err;
   310	}
   311	
   312	/**
   313	 * ads131m_read_reg_unlocked - Reads a single register from the device.
   314	 * @priv: Device private data structure.
   315	 * @reg: The 8-bit register address.
   316	 * @val: Pointer to store the 16-bit register value.
   317	 *
   318	 * This function performs the full 3-cycle RREG operation with Input CRC:
   319	 * 1. (Cycle 1) Sends the RREG command + Input CRC.
   320	 * 2. (Cycle 2) Sends NULL+CRC to retrieve the register data.
   321	 * 3. (Cycle 3) Sends NULL+CRC to retrieve STATUS and check for CRC_ERR.
   322	 *
   323	 * Return: 0 on success, or a negative error code.
   324	 */
   325	static int ads131m_read_reg_unlocked(struct ads131m_priv *priv, u8 reg, u16 *val)
   326	{
   327		struct device *dev = &priv->spi->dev;
   328		u16 command;
   329		int ret;
   330	
 > 331		lockdep_assert_held(&priv->lock);
   332	
   333		command = ADS131M_CMD_RREG(reg, 0); /* n=0 for 1 register */
   334	
   335		/*
   336		 * Cycle 1: Send RREG Command + Input CRC
   337		 * Ignore the RX buffer (it's from the previous command)
   338		 */
   339		ret = ads131m_tx_frame_unlocked(priv, command);
   340		if (ret < 0) {
   341			dev_err_ratelimited(dev, "SPI error on RREG (cycle 1)\n");
   342			return ret;
   343		}
   344	
   345		/* Cycle 2: Send NULL Command to get the register data */
   346		ret = ads131m_rx_frame_unlocked(priv);
   347		if (ret < 0) {
   348			dev_err_ratelimited(dev, "SPI error on RREG data (cycle 2)\n");
   349			return ret;
   350		}
   351	
   352		/*
   353		 * Per datasheet, for a single reg read, the response is the data.
   354		 * It's in the first 2 bytes of the RX buffer (MSB-aligned 16-bit).
   355		 */
   356		*val = get_unaligned_be16(&priv->rx_buffer[0]);
   357	
   358		/*
   359		 * Cycle 3: Check STATUS for Input CRC error.
   360		 * The RREG command does not execute if CRC is bad, but we read
   361		 * STATUS anyway to clear the flag in case it was set.
   362		 */
   363		return ads131m_check_status_crc_err(priv);
   364	}
   365	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
