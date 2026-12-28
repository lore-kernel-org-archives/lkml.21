Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471183;
	b=XO+I3fcOlosVGC/IlyiR52zuDM0HLnLcABxL6JnNX/5qWLTuHVBDBCuLY0CKqwuAyztT
	 QB8jh2F8M4Roda949QH2JEFBErDppjK+9sapZGOxFN+aqMWHFk+yTULRe7wicYWkIRbZH
	 F8OyL7CkLWYMp5Hkjaeou1Cn80KEblKeX7Wml2d8uBdlzkjQO5HgcbSepLnm7nmPlZgBS
	 6RgOw6JS8voJZj7jsoMFwHNKNLKfO8bs9UemmsD9Gw9B2jW2XT+yGD0GuDeJw9VcczXqr
	 OYIJXPGlkfC8I2jp5DsuCrXiByPo6+SikwlIkFL0D/0bAuQYqrNJeEWNURgG+NUKc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=StiDzQFhPeoj59lFjV3TlK5ge3OvB8CL/MDjPqMaRi0=;
	b=H+47Le/8ivxK+fJsT+9mzzPYAsJWHEdVw5J+V4nkDDrmlAFEMCgyjPyo2J1LYndZkssu
	 iUiRRecOIhOPTQiLWV7ovYvOsRWE8ZhCM5A6YEOYgf5Va+B+X350VkbvGMynflKTeSZ5O
	 mifDKARauLifPrNpARBOpPfAPS0KMyhE8Qd5y2blqSyQ7XQs5eMKdFmX7fVRfUTyaCia2
	 GtFZsnTMuAmf40bCcV+VVeG/ZGWCDr+UCiVFJ1w6NB74+vsQhzuZ4x/3zUY/Pt+39/mvl
	 2UItEDe+n2awD03K/n6Lsl80IGKdDeJPR+jRFQkTUhQxLr+l/fVn47RZt4o/O4Z50Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4XVD3WZ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DBE606A689
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DBE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4XVD3WZ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so18268a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471182; x=1799075982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StiDzQFhPeoj59lFjV3TlK5ge3OvB8CL/MDjPqMaRi0=;
        b=H4XVD3WZuvYPXU1Nk9b77qny8asg7uuSm0Nvx3WOg8zoQZy1b4OU1KfC6vVxMbziM8
         EsIMYE+TnRkHYlfknORpyijFNTnml544Zxrs/+p1j/LTu8LA7+QuYzwNmK6uprMQStDL
         RcvwMY1BBodwChipqTwHzRkL4aoGlyqpAlydiskAsS6mdCJT6DnhiP151yIqgFFC+EhW
         fTult1pS0vCJB2wp+ooa0X2b+qV7B+GZLccisJyawOOqHDndRducLNw1T+L+6+K7hc9r
         m/rvwshAeB+qaTh/d4T037YDHa7WKBChHTRXMezF2Oqy4YhN3SvCLsqXY/TSeuoL7kpR
         hdxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471182; x=1799075982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StiDzQFhPeoj59lFjV3TlK5ge3OvB8CL/MDjPqMaRi0=;
        b=rriqCA0f5/h1gcV0XidRGYB00QB5OT03tFB03g1NYThDY21jKLkyEeIp8ZTGf4aFB4
         sCfv0VFgzaOfxztK7PudHHXytMz/tDXdqMcc6KUNJ9qMektvrUT5uuO3M5yT8odY5RTV
         CyQF1GkA0FAH/2IuSvDwnOuYH6i2TxkCxa8YTALb142CUCAevLM9z3za3RSZ0W763e7+
         UlEKf3uggc7AG3k80zGjyQKj+QT6anNLaI8b6VVZ+KuWV9sDnqDEv+iJKVl3w/N5eOoZ
         orMrj7uOjrgoHzZSPz49AiCl8biSFub4wtoLdeeuEj0vrDE2xb/eaIWy/VxA+F+2K9RA
         CC0g==
X-Forwarded-Encrypted: i=1; AL+hErHXYn2bAsiTRTZ6f8aatGBn8mDrEYL8dursHZScsgYb8lQylhlIP7yolEUOxqigs1Ydc68fuJTcd9BYtfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGklP9BD+JQLm4lXFKq7XXdaBzUE1OKu61Tr+IZRO2boDk2gfUZ
	ehTmlHnraIgnq3pRyL/snzgH+qgDGqy98UuyMcTqH6GxgA4b5bAfzTxh
X-Gm-Gg: AZFdTZemqOSKpkz1dFnqSecNc7MOJjolKNMnTCkwQ/O+kqSkibxDoU4EhZ1Yj7DNIOT
	fDFPTlNfY66BsQbCiCpTngZoKIR6louXf18SIV69ISjky+OrlFiZIPTmInzmw6yg5pUCdt4Xvni
	eJJyFCNGwgIIvBNV1jiRTZV+PPJyP/IiWTX1ksQ7ZA0cGpDTWIYKOoOOzeX7ZEoG3sSLKIZBdaL
	8zy8wkodXLB2N+JOsSS9R+Fn79JmbuOASHA8JAIldh/pyz78fpEJLdoYwEMgkrLnR73tEibNMRu
	wWf71Wk6qSVp/bhm0zJuJScdfRxp0DFpioUvn/1HK7l/JlSfYd2iJaaywaErDio+yTWrFfJSWxt
	zWM2oAFP8mFVHFWwxStNdlNnj163PZea8awc0CNXFCS7Jwhtcgef3k/FPvVkJy5qv37JTn0QZ/j
	7W+8RV28/Foz1vunIDNuquJE530daxFaphGWhzyY76INy3gyaZPhKHBAihM7pftLaFqGSIIcaIQ
	sG4ev8m/QSgi1jx/9h1y9I1TM7v+f8CAocm9exCowCewlKYEFjxjyUxI7mG9pxgnEPrfwXC4CuM
	fgp3/uTG4ALx/B++wv0xvXshOvDopn/OY5cuS5MG7gQSAEA=
X-Received: by 2002:a17:90b:1d03:b0:3bb:f120:3e1d with SMTP id 98e67ed59e1d1-3bbf1204e15mr12642873a91.15.1798471182463;
        Mon, 28 Dec 2026 07:19:42 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm19423958b3a.57.2026.12.28.07.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:19:42 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] intel_th: msu: Cancel msc->work on remove
Date: Mon, 28 Dec 2026 22:19:34 +0700
Message-Id: <20261228151934.454791-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261228151934.454791-1-congnt264@gmail.com>
References: <20261228151934.454791-1-congnt264@gmail.com>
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

intel_th_msc_interrupt() schedules msc->work on system_wq when
msc->stop_on_full is set, and msc_work() calls
intel_th_msc_deactivate(msc->thdev). However, intel_th_msc_remove()
never cancels msc->work before freeing buffers and returning (after
which devm frees msc), allowing a use-after-free if msc_work() runs
during or after removal.

Call cancel_work_sync(&msc->work) in intel_th_msc_remove() after
intel_th_msc_deactivate().

Fixes: aac8da65174a ("intel_th: msu: Start handling IRQs")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hwtracing/intel_th/msu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwtracing/intel_th/msu.c b/drivers/hwtracing/intel_th/msu.c
index 47928dd7d1e9..92a5b5096a46 100644
--- a/drivers/hwtracing/intel_th/msu.c
+++ b/drivers/hwtracing/intel_th/msu.c
@@ -2172,6 +2172,7 @@ static void intel_th_msc_remove(struct intel_th_device *thdev)
 	int ret;
 
 	intel_th_msc_deactivate(thdev);
+	cancel_work_sync(&msc->work);
 
 	/*
 	 * Buffers should not be used at this point except if the
-- 
2.25.1

