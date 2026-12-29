Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558948;
	b=viypGMCOI1GWY3AgH13+9wJPci2yG4JZ5SthBufyuPGRE+MfnAI8Yq+BgJcyOeUMtCo1
	 WEcwrT9PVOrIi7s4wgZwdNQcVpUCiiXMB0Sl0mGQsea3+rJ6NjnBUZQXmz+9cBspzUKJ/
	 efeVvY1f+Q6AC16x9fPVs+VF9J7OA69pTw36tldAWOt+HRhNhZIChFiDDZL15LV/jTBep
	 vcEwPK39/KVuKnMdo+DfBweg80D70QJzXmVPqLOnW5yQQn7VGScNdq7vrIcCOpKvrDun9
	 r9PHp8/G6VqLi8mvwhbQoQVdEkCxBhn+GYxKW3WGdtiXKd9AO7uOiaBWEfmrS0YySZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFpV+BSpZ3WGjjaqqJwLvRjLwDqNs/Z7uuDi3pRfAlA=;
	b=eIwR2LPwMg6Z+g71vzm3qCTL0SyDIob76u+a4hEzgDGOASsdFk8CSa/v/1JI0hFqKClE
	 woaS2IoiVJVMZsLA08Ext5D0DJ+FZITMpe5yT1Tw6cr9iv8nHSOdc/CAMnsBuTcrkG8Uo
	 k/+kwLnL6T6mrwwscR7OnJHDJ98p996P5o009crUzIjbIFZ+2DmilIvFn5ONrnXl/i5U0
	 DIZvdpINCPZH+5KBRGWuZ9/++Jrkm7+S9ufUGyqoXrgP7X+LLRTSLyDKx+4PFW9H0G/hC
	 g6Wsl4PYTMK63aJIAcEKrS0rxzYMylJnCVXxT5ay4eaTRfJE4+wiO32cvrckN7pG5IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDoA2hPl;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F20606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F20606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDoA2hPl
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso693853a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558947; x=1799163747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFpV+BSpZ3WGjjaqqJwLvRjLwDqNs/Z7uuDi3pRfAlA=;
        b=TDoA2hPlpFFKbL57x1J0QsvFAnzoANiTNPqhLBkcDWcEyWbg7KFTsRa23sywVxSQJ/
         BssvZOvyAY29WzM+P00KtjoIfnOTprHYpNfR2J68Bcr6+QXTexsrNWBejGEk8GUOkmtM
         R+fwhnXKcwfeFubvvkKiOaAdlqWC1D0EKhHQoQWhbtKv1Ey1W0jPsc97aC5TfP2JA+0s
         /atI1YguTifzlDAPpm03thiTCacVHBHyqOQGUmLKWWLQqtQzClKeASA5TuyAz5GGBYEs
         oFuBfam4CzG66y1NaTZOszyEYcuISoVFrXnjzK/vNTJpQ5JgUfQBAHYwRpVKZhmYz0no
         a4CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558947; x=1799163747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFpV+BSpZ3WGjjaqqJwLvRjLwDqNs/Z7uuDi3pRfAlA=;
        b=VMCG8X7WMtbNtvJXu3hmWiWNV+6Oni2Vb0RGdTCC6GUz5AGPLxm5nlKXp+OLESfq1y
         fz5CUGWNiEgJN6xymhgJ6Bgo7sVmGTgG5Oc9MOUASPHShwf6jNtBpPav93nCoo5ZOt5Z
         Jt9rlUJu5PBo9VRkRMo7ii++h9BCB3rLbCW65qpBgr/VXi5RU/9+PWtkyICHdbjbIEFa
         5jFc/lR/isaXx9SIgkeM38ixiXutOBUjcniaR0JtDkfcmRE2U/SxnS7yPfewDT6mn3vs
         z2ZqDwdIl0Uu4ydltiziDlVj2Ox+XlowwExaCskFAXybRRQ1hS6Yn539OxVWdq2Qxgdx
         s1mQ==
X-Forwarded-Encrypted: i=1; AL+hErHy08CryidSXf9q57fi+v48ADsnOqFzKfeu2EGcdrO/ZqBQoYLkl/aFQiimo6lTYOZwfSNR/JP4Wz9PF10=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTa9SgfK7wxVTHq/BFoqoZuEgJye4AiYSfJ1sbpTu4d9GCQojT
	Crs0udyf1uVrZmxA4GUZGNziYRzl1iTRgsOkqz8jTCRQI0lBo+Wu+9+P
X-Gm-Gg: AZFdTZeQp3hQeqHJNvmkpzCGvVR79hkgGqy7jleXkmGKzgH1JlOb8UyNzBVFguAIdYO
	+TlMb9E6tHRnIM1o+TAKWnKsWFunXOOxr+66DzH6A0RT4lLghFBq0mUPqdzNI9AzcXgn85cKbtu
	DVo/z/eE8sBuiefGChYvqmIdOkYaJwnsQAa6vZk6UGRX39o1hwym0nbpmmK1sOwoxmLKR+gO1dw
	EkO4Iphdx2QbNiS+UqTvE3/8FbiQMgJZiAH4WGP9J1C940YTkVCDnDoJD1R1iNfoPrPgFGjcIs1
	apnFMT8/UyK7q3MFsf3qQIjkvNQUPNUDYGxO+pmiqPZE57KK69t/Zfol6uNs+D3swyfTuSl4w5j
	RgUNrhPf/G8YlNT1ehTbiEcq91ezic42GJ46/fdfdGEwvR14KiaOug2hdjfvfULpR8ifuNrL213
	5WesI/SJKtLZTfka3bRJeDtfT8KXu4f9Ekga64wm88YaJ8QVze3qDFHXQDIUzZ/edVWP2QJ7X4n
	mM/QRpaLhtBVUQA91nwVgArS5Z9Uad12EM85AMIHMsYeSr5YpaACLCTTsA5j70CuXEqE3qObc2v
	qZqc1ZVYgEmrdenZHlb+e2LCsyjGls0CqrPL+skHinYbo+4L7WJ/zSMCJzJG2ZZ9hN4=
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr11992483a91.54.1798558947291;
        Tue, 29 Dec 2026 07:42:27 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm32390110a91.6.2026.12.29.07.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:42:27 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] intel_th: msu: Disable msc->work on remove
Date: Tue, 29 Dec 2026 22:42:15 +0700
Message-Id: <20261229154215.1603201-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229154215.1603201-1-congnt264@gmail.com>
References: <20261229154215.1603201-1-congnt264@gmail.com>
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
never disables or cancels msc->work before freeing buffers and returning
(after which devm frees msc), allowing a use-after-free if msc_work()
runs during or after removal.

Call disable_work_sync(&msc->work) in intel_th_msc_remove() after
intel_th_msc_deactivate().

Fixes: aac8da65174a ("intel_th: msu: Start handling IRQs")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v3:
- Switch from cancel_work_sync() to disable_work_sync() (Andy Shevchenko).
---
 drivers/hwtracing/intel_th/msu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwtracing/intel_th/msu.c b/drivers/hwtracing/intel_th/msu.c
index 47928dd7d1e9..d8a8d519e241 100644
--- a/drivers/hwtracing/intel_th/msu.c
+++ b/drivers/hwtracing/intel_th/msu.c
@@ -2172,6 +2172,7 @@ static void intel_th_msc_remove(struct intel_th_device *thdev)
 	int ret;
 
 	intel_th_msc_deactivate(thdev);
+	disable_work_sync(&msc->work);
 
 	/*
 	 * Buffers should not be used at this point except if the
-- 
2.25.1

