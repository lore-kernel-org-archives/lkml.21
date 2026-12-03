Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264037;
	b=TDMaduvMUhYd0/vELpL4bToazQDpkyVPnP58+xh3rjeGAJThxSWBogC242G1gTf0M+Hw
	 myaCgoAUDOCfSUBaSjueN1rGRzJMQKQ7flXFB/PNY3i7QL7utl/EX6YHjc4zfP1sKxrzO
	 fM7JC11KrvTI9LQlNFQRtVnwWkRUbdWoSC5OqscJSDG5BEXp2nrWeSuCrkxsRPZ+pTvDA
	 +Ty+xkYfJPSNiFQZs99DZDeEGVVgId/sRPtjsvAKA9FdGzDpsXfI1gErMnAhTbvbHFCp7
	 clPjyTk3Y/D3ln0U6lYoje/LZCsRqJHtnODoMlVIysqqTeO5XEI/23CufBdl4EGgJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264037;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NTY3MpSYRrgE7SrkPrkMmI/UB6zhWGfwos6oSLcjK1s=;
	b=JfJdCJfbRmBivqyCS3TJh8fGSXbIjqox5ny3otb0MhqhstDA+1PMGvpaSi/Al5xrQQHu
	 v1tdlZ9rJVu715m2La6PXfCvHW/0yenxWMBWux+np3FwQvox6BW688+iG0vCxKkoYt58i
	 GErj0YJzhT+v8UHXjQ6P21e+1Wt0cxPznFH4IIpIaIf0fBxVdhRku1pxIE0h5Bb+mkHBG
	 vIUySjPw+cBXHmI4rm0lbgZWyR21yquWGS5+dyn8uq8O6yZ7A0mhqF7GDuZ+SIdhFDiIY
	 SPITY80rkbOc3YbenynrS/E54ZJp/ugKBpI6jxEdvAhMGBl4u1+l+7R6z61604muojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=GAiBoTTC;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B915606A322;
	Thu,  3 Dec 2026 02:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B915606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=GAiBoTTC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=GAiBoTTCeVS3ZdYnCtdVO/GQvwE6ikPGFcVl2pCgd7q5UI4J9/FqtTRUazQ3XUreU+4XUTBMuTR9u
	 A3+RFnWNXO9ZHxt8vpRuv7Cm2ocspDa027b3l3R9Zc+e9aTWC98zrPkshTIWZ8xTWcy09nV4dZUaD7
	 QNCv0m4QVWgh6Hr0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b10d0605e4-352f2;
	Thu, 03 Dec 2026 10:13:52 +0800 (CST)
X-RM-TRANSID:2ee46b10d0605e4-352f2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b10d05e375-59302;
	Thu, 03 Dec 2026 10:13:52 +0800 (CST)
X-RM-TRANSID:2ee56b10d05e375-59302
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC: enlarge the DIMM label buffer to cover the worst case
Date: Thu,  3 Dec 2026 10:13:49 +0800
Message-ID: <20261203021349.462-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261202211435.GAaxCKO984UgP1llg5@fat_crate.local>
References: <20261202211435.GAaxCKO984UgP1llg5@fat_crate.local>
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

Hi Boris,

On Wed, Dec 03, 2026 at 05:14:35AM +0100, Borislav Petkov wrote:
> So you're basically saying that we should "fix" the code in order to
> accomodate gcc's wrong estimate? I.e., wag the dog?

Fair point - src_id and lmc are u8 and the channel/DIMM indices are small,
so the labels always fit in practice.  The change only tries to keep the
build green.

> And a W= build should be -Werror?
> A W= build is there to issue those additional, false positive
> warnings and -Werror should be explicitly off there.

I don't think W=1 should imply -Werror either.  What I hit is a different
thing: CONFIG_WERROR has "default COMPILE_TEST", so an allmodconfig build
with W=1 does turn these warnings into errors:

  $ make allmodconfig
  $ make W=1 drivers/edac/skx_common.o
  drivers/edac/skx_common.c:790:87: error: '_DIMM#' directive output may be
    truncated writing 6 bytes into a region of size between 0 and 9
    [-Werror=format-truncation=]
  cc1: all warnings being treated as errors

Given that, the options I see:

 1. drop the patch - the labels are fine, gcc is just conservative;
 2. use scnprintf() at the two call sites, which bounds the write and
    does not grow struct dimm_info / edac_raw_error_desc;
 3. keep the EDAC_MC_LABEL_LEN bump as sent.

I'm fine with 1 or 2 - which do you prefer?

Thanks,
Aibing


