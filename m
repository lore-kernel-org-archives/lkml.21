Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809616;
	b=Lub5rDnZ5E9S+FNqqW6igg3HMJebaJuyhEAnvOCzWTD8kBUuQHvXNH3Pd2rmePoXeqCp
	 tPWsA/0O6JVcgcRMzanVdHItLA4xUqdFuHATZsZIQxFiITxMzi5i+meHtxyiX1B6phRaN
	 4hrWyD2uvQKYBIzHLQEo2kdP4jCyxH0RD3tLZuGy/l5bPLgzeMLNXCA6zj+kFehi8Kni6
	 grOETAPuJLAOdhTMhHGOZJLTwpG5eEwZ+/pbB1Wv31G40dfTqdiqhKRYQPEQ4fevVtAd2
	 Tube8Nom+s+Qc4PtKyjmfxpiPpjggTcfat6TBntQqt192haqlvywMvT1FJ/jdGuo40w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfYeM/Bq7aNvadZZnB19Me8tDekxr+uZOORkWdo+mkc=;
	b=O/zkUZr8civ2Me5wIFdlUcwLHWD7cjb0UBIy4gPpgKjZObzNvR7H7f0IfKVMk2mRh0ua
	 FOybShwc7Pm4hNy6AIuTsX4BpR7N2EiMPke9vUpLXoHDdMRtegX+icvQRNGQowP2nhCNp
	 x84SlN7LzanF/Hn1o3vATkalk9nLbydUcVQgpssBHYG/QffAw5TAUAI2kwQxJOWuFS46Y
	 tl3mgwWXstLNdTLvXhbsaT3+u0i2eVqF1xsielttx7ldaDE8MZHvP2v3Rpid/h2bPr0Z7
	 DeUx6qFTOy81NgipkZoB8uUMKzPTLOJTEahf1miHPJiwVnykXZlCmbHjHyoJ7E1FxDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5h6iBS8;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A35606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5h6iBS8
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso694465eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809616; x=1797414416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfYeM/Bq7aNvadZZnB19Me8tDekxr+uZOORkWdo+mkc=;
        b=r5h6iBS8PeCE9fPEWWHLus3w3s6OOpTiPKkzJcBBtdSZbC1WhxM8nnFbKxsPoNbfbr
         mwRGhKjVa0Wk+zc7D1jvJRRKwnaUvsUyqMgMeA+l5A55a5S6FNDLrbleDxZ+hZenMLSV
         23VGHM4Zz5q87I0kv4iy23QphhtwTLck/x2PTVJFBLopfH3pdaSwAKXcrDiJiBIWxEj4
         AusLqK+tZH9APqTBUGwa62iZTVkE6bcCOO8Ur4FDlCOIAmwrkTt9O2ecAmryRWOy3yBr
         EYXSM6MdYXWY7NxUoE2k8k5MSWz5YYJFDZ53qzYG+3ib40Vz+M8ncSNyD/VT/2YfDHMy
         6S9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809616; x=1797414416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfYeM/Bq7aNvadZZnB19Me8tDekxr+uZOORkWdo+mkc=;
        b=oTSo4vr4nCC3RJip0FIFaCjlKcrpnqljNumFgs+K4vM3Vc3OaIpiCqjkrUuYSI9ldJ
         zxf50Gg2kpGKnWzROUIMs+vHSZu049UZGlwrz0u6NMwKMV/p7SxVQYSV2Ih0LKQdBII4
         UQjq3gdbLbYnQOuWVX23Tfv/0YCwIaEQU+sTLZYJyqMVDqlRyCuLXYfmhID3RYizOX+H
         OhaF7nFF0JTc6L0ZeTKcLTNRVSrOVmpjGDI4ciQg1fOVR+DsKhh8Or6NDi0mNatgfodV
         613/mJboSkyaVRoV4qQdH6DAMBa8nYIeUbIdydzk426Wi5Y6txwV5HgamvfMdqCh9SUD
         rwoA==
X-Forwarded-Encrypted: i=1; AL+hErGCtkrLop1U7pR7WKXnBKUFYFGXQLojf5+pSTAjL2hRhcIEQiWI6MxqaOE0u0KdnRHjuxmspsuJqHHY3zI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFNzQoi09UERqw851AttT3OwEiiTMpAJTKC/Uxr9cD1MmNIlJn
	xW4mlYJlv0wwulG7K7z4yJo+LEhy8umTMGZi2rww4Jkn0wWkZySX2pwz
X-Gm-Gg: AZFdTZcbhnTBTEfC4MlcrnJ0nv6lgLMzmWIcvJq+cwN6cYUWWc3bVNxNNb7V9Li7Tpj
	ClPZ86kZSB1W1AIVenyj5imDyKEdjRwVN4RkqbGZJK5jSYsLvC3pBUVECBU0/tch8gZpcKW1QoO
	rN+m+NEP0FFsiSfNJYSMxNzF8r2BwJ++iXGSq33DOI2eUO5XNJTyqHOc9XROFnCKCpVHhZM6TVK
	7m/2c5wwdH7NUsCUGjVZX2xGxyXFSWeTA3AR0et3RIVuZMpXRw3uefPWbBa8NCfG3mZEBqnuXbH
	Zm8o3B1req35j9S+nKTDRgBEbP09TUkEF17Jcsd486SHLswlwa/6E45ntybZRazh9fQwXd4hw7M
	a/nYwrDbNM20zsXmCS9lOYUm6mT3tKDvtU2Pj5k5YalDzl475hXtosaCh9hlxPZ4R066QiVv+q4
	BUYNTnAgSZCXACt4XB8SApu6EZET9h9n13wXm5b1f28a8r/X6svy8fTOIIv0u0FTdsY2BDGv5dC
	4KG3l6WG1pddaVVMFUBIPjv7xNDFLiWUF4a0IRmwg7umrWMjs1loocO1nCyUyxofJLqU3Q3ABed
	dNQ81fz3C07NF9SPCLk7CuWQnzsW74g+PlVIYnwZz11pPoKgkFQHDXIKFpZyRFyQqBK1zlNMC2F
	P1wNEDKYblLdr40bCfpF/f3mpaF8GOupsHytC31J8WbIpEuyKpNuNq1dDq8q5dWXMEEfyR3vrPW
	kTkM/kzHNI+ppk046Ff/AwywtXmJRrfVUuDt2VrB5weNACzrUHxsFIMq4UZxbrg1S+
X-Received: by 2002:a05:7300:e9d5:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389abec5a7fmr5482678eec.4.1796809615547;
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm7077226eec.2.2026.12.09.01.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 2/2] iio: proximity: sx9324: use an int array for the sampling frequency table
Date: Wed,  9 Dec 2026 15:15:36 +0530
Message-ID: <20261209094636.7679-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209094636.7679-1-kapoorarnav43@gmail.com>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

sx9324_samp_freq_table[] is an array of struct { int val; int val2; }
that read_avail() hands to the IIO core by casting it to int *. That
relies on the struct having no padding, and the cast drops const.
Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
proximity: sx9360: use an int array for the sampling frequency range")
did for sx9360.

No functional change.
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..7312b1d9ed05 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -241,10 +241,7 @@ static const struct iio_chan_spec sx9324_channels[] = {
  * Each entry contains the integer part (val) and the fractional part, in micro
  * seconds. It conforms to the IIO output IIO_VAL_INT_PLUS_MICRO.
  */
-static const struct {
-	int val;
-	int val2;
-} sx9324_samp_freq_table[] = {
+static const int sx9324_samp_freq_table[][2] = {
 	{ 1000, 0 },  /* 00000: Min (no idle time) */
 	{ 500, 0 },  /* 00001: 2 ms */
 	{ 250, 0 },  /* 00010: 4 ms */
@@ -424,8 +421,8 @@ static int sx9324_read_samp_freq(struct sx_common_data *data,
 		return ret;
 
 	regval = FIELD_GET(SX9324_REG_GNRL_CTRL0_SCANPERIOD_MASK, regval);
-	*val = sx9324_samp_freq_table[regval].val;
-	*val2 = sx9324_samp_freq_table[regval].val2;
+	*val = sx9324_samp_freq_table[regval][0];
+	*val2 = sx9324_samp_freq_table[regval][1];
 
 	return IIO_VAL_INT_PLUS_MICRO;
 }
@@ -478,7 +475,7 @@ static int sx9324_read_avail(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		*type = IIO_VAL_INT_PLUS_MICRO;
 		*length = ARRAY_SIZE(sx9324_samp_freq_table) * 2;
-		*vals = (int *)sx9324_samp_freq_table;
+		*vals = (const int *)sx9324_samp_freq_table;
 		return IIO_AVAIL_LIST;
 	default:
 		return -EINVAL;
@@ -491,8 +488,8 @@ static int sx9324_set_samp_freq(struct sx_common_data *data,
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(sx9324_samp_freq_table); i++)
-		if (val == sx9324_samp_freq_table[i].val &&
-		    val2 == sx9324_samp_freq_table[i].val2)
+		if (val == sx9324_samp_freq_table[i][0] &&
+		    val2 == sx9324_samp_freq_table[i][1])
 			break;
 
 	if (i == ARRAY_SIZE(sx9324_samp_freq_table))
-- 
2.53.0

