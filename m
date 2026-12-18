Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596760;
	b=BkpbvLW8eVBBG1GsD2mO6NLJQrLwEHyAd7EmSKC11HGWrfYPlHwR8LokqoJ5fKk4PX7s
	 cpY3ljV8IUVE1EuHMStVc1vUtNj3FSy/D6SyT0EykiV3txtJMrgCg9B1RSKimevbbzAZl
	 xOYjGcpnxuvlq1oB/NGLyuQdWrh4BsfvPdJpQ0Rf9jtRG/UYcv3Y/Izf35H1ELlDgZ9eB
	 Q0I6smxtQtsmEI6EOalhOfqJsMCZc5unyyPxUsJFWSeFGzsDo9+yQT5Zy7jsFtYshDWcF
	 cmGKiQmg1a8pxLmenhSnUFsujnOmLFYRTJgDMnBPhQ+lrG2XRl7dVpvKTD2POzAq2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
	b=XbFxZ0Va9L8Vsy+ibJzTNGkRM0zT+lDsAWdbNs/izEz0MMdOpDt+pAB+433TEX1g3cg4
	 +V2nm0ygs4DMfYVumjsz/X7oRKJIsH6eqQ7X5KCWIaWBmDNMYpwv7DMP2gCu5NtepoXZx
	 GpZOEBLTUF1nRJPIb1DT3LnHMmU45IHWCgmU3BNgmODD0V3dNACbQYCjhZSaHrg2zkQRn
	 CZ4IaNpqKIrbbkeYT2+RQhsY9sv+jJKusJwpwkdMjD1fRLJFtvyZRtU9ot/iX/j/Q0LWM
	 wqTTwoCDsG0+YDQ5apOtHZ1/NP//RJLdr5vZ74zogUy7tMcbWhd+nMGHAEQ68wVGfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TGRQHprd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDAE60705CE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDAE60705CE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TGRQHprd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14283575e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596759; x=1798201559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
        b=TGRQHprd7QVpJb/aH4CxIzgUt0+eE0paxy4v/zJyO9y1Z7AfgLs8TBcMpSmgj6TgsM
         M4gtSoPAKKIry07zBYMQmJja6IzHAA+u7Fik82tZbBwoi8REh1FLqZbc80XgTbHVEv/8
         SyRDWG8Xs1iqUmN4EA4DWlEGCzabGv3gPdCLMaezRuNBwArzamEJc7AQmKf45sAr1Yix
         epEgSCEpbZMGl2OFul9JPGUbZjYA6kNOKy2m9gffJQFYPUe0qGtCGjoY8/A+tRPj8iSS
         s3LkgHUdEzQpekRhLZOWtePNpmAgQRk3yozAVL2lOrQal33GlRxLYMODKb51EwSRoDpT
         ikPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596759; x=1798201559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
        b=TYt6UKK10urbhRuEDeZruXjCBlG2zv/50nS6aNbrmzy3uFzTV3XUUQL6bClk8t9i8q
         YvhFM8x3/qoANOTpQSP6311zqMAPUZsI2K1Q3vrVFs/KnKgBfPRXfG4yYcXu8ICK+qIG
         t4f4DUkrBry/7FadE1571dqEcy+JTIM2ftndbXTKbIi13wxeWz3R8z3qceGzzmIgKF5f
         VSZ7bcghvKclHX9bcFXF2qsd65DH4rVrA40rlMWhp3txhCr1tKidrW/qutvfWwCPkUCP
         gLeCQl4Z46csBTRUGAAxEH5SPFCwYHpdUCQh3PzXK11nN7fRTTWgJ0GHtl8iBDCbEBYP
         MeuQ==
X-Forwarded-Encrypted: i=1; AL+hErEbojoEkNIXQHRWClNh0qtsS+/cOR/XWZqJpex2iGoDaW0zn2hg0xfQ03PuYiK2keBUVN+3GUeYqxRZjpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBphPVbI9cfgMVuSpun4WUATr6yjI+kA70yT0Bww5f1MtBgCI5
	zlvqm//4KtHmvcA7CzYMv7NPsUTxPYC55lH/6LpEOO2jMtqwIdrBjqK1eM1Ttmov/AQ=
X-Gm-Gg: AZFdTZfGDqZQzCrV0N2dRm4VdwO7YxPKRz4QrcGa4DVWPuuxbPXY9Vz7NYBT4RQQhyj
	QGhb10qvff2xROOXA/QIx9ePFurSXz3E3tBX7XrbKPUlv7GnCbEakajqUy4X1A6ISVCbr50IlJ1
	xZK+Nou2lst26Egsh2z9crfha+uepy6SQow3+fLaepkWUcYB8IsbkDEUZJwZaEDwXcXDn1ydib8
	sVp3uSVif/iiunTbqT04vqisorbmS4av5GqVjqRfrAci3LaoWGHZG2WlUj4+TQ+WlMKldOJHrAW
	vEE1XjgyUbwjEn682/IPWd+dvyn5ELaBBA+7rbxPG6qhJCgflsqZ8JA50b23mnpHXeDTsvjYDa8
	pLL0R849PJ4yfQMCp3oDOPd+whcamT0ZwyoqKo8V+Dac90GVOP/9guskbEbl3taNCoNT+sXYr8+
	zGj9pzQF6jIp22sF1K1nQDAbWRGFwmaiS8jZqF5as7cNo3gTBinFSAUa1ymrywjaGd9z4HSbyb5
	H9xqoXi4wvWxHxo+X0guvo6U/jAf4s/9uYvDf4cKfN6n4h3jdx5EbX7HJLFR03kWOGTClrL9UKI
	0x4a2DnlXe/P61nR2dKgQuaTs/UpW9ub0EnEu5AyEFaN4zlxbKCjNM0oAvWc/GScyoe+mnYggTV
	zmXniGRwEsiwuBNZgT/Fc4K1/UCUqV+Q2aVtxQqQu8B2KghF8wGk=
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd9e0b122cmr84112585e9.7.1797596758976;
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 36/51] ceph: fail async unlinks that get -EJUKEBOX after the submission
Date: Fri, 18 Dec 2026 13:25:10 +0100
Message-ID: <20261218122526.3429257-37-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() skips a request that completed with -EJUKEBOX,
as ceph_unlink() resubmits it synchronously.  But __do_request() also
fails an async request with -EJUKEBOX if it is forwarded or kicked to
an MDS that is not active or whose session is not open.  Then nobody
resubmits it: ceph_unlink() has already returned success and deleted
the dentry, but the MDS never unlinks the file, and no error is
recorded.

Skip the request only if it was never sent, and fail the unlink with
-EIO otherwise.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..34483e745cd2 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1286,8 +1286,13 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 
 	synchronize_rcu();
 
-	if (result == -EJUKEBOX)
-		goto out;
+	if (result == -EJUKEBOX) {
+		/* never sent: ceph_unlink() resubmits it */
+		if (!req->r_request)
+			goto out;
+		/* the MDS changed after the submission, nobody resubmits */
+		result = -EIO;
+	}
 
 	/* If op failed, mark everyone involved for errors */
 	if (result) {
-- 
2.53.0

