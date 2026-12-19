Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639556;
	b=CcxVXXvHj3GEHBsXs1VCpor87yMczygEdl1E64eWbXiiRjWP5l6iD1ld8+TRZfD7Cg2S
	 NEk2iECs9GPq5uNfbQ8kKP54i7XEFel9ihDVzXKVvq7qvovRXtrjigT8tdtgnqasQV58s
	 g6W6OjWG1sLX0WuM38Yfp3zETPTPQfxp9xmkEdmuDBBI/0GaZ9Ss9nDgccuvA86UXce1K
	 8aFOSZNvVZ3s55AqzX5vVox0qXMHUvvcUkBid33vGXuyyuVq4sI+W7Kxw53bpFrJ3Ll96
	 aVm1FO9jJHkV6FrxrXa6rbuEfkdnnKc8KXRZ0V/KOK4O+iHs133GBSFnb0lCUodsfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
	b=jCndN1ns2PMA+pkc/Jqc78bu9fIGSOo0l5ZCj/ipKXcn5HOxMQUODMRbV1VHTycS3cxO
	 jCgwnCeFLcXQmPQdMIoZ7dg+zjGCYOzzulV1GiazG4VbBL2iWCKG7EJB2Ohx4yLDA+HYG
	 OWelxmhTjdntwUJVWlAzH+8C6/aRgyBu1bV5ytw57mLGq607JZDtEKxMviOTjE74EOEAe
	 BSGcJqOZ+ziLLmrzJRU9VjwvuBpZuW9AO6pMGJnK9gdburWPUc/f6HB/yGtabafRXvPri
	 kjkAX/kX2yKx04jf2y4EyWRhB7z8ONhVmtsZarHswnBwhib0nkHcaJgX5wb01m1MC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lC7n025F;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E1606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lC7n025F
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso1379296a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639555; x=1798244355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
        b=lC7n025FA8hgSvcNRXAcVwU1biuwhBaNFACC2O8m8sURdXca4B7NF/Daix8JDdWaUB
         EbPBtNYTnQlaRPc3vwrBLtxVe3b21l3Lruaq3QlvmfaYePvSPqI3vmr5/OlWKCIsKIVJ
         MX2UikLSSe+dtB9HeKiBh1g02DmeSisdyZ4iwZTejjFqilNPWuGcOJao/22aRGNF5aQT
         O8O0yR4uR3YadubaZ9TP3hEqqjyS+oCEDAZOYMw3pTBv63oNeWOk/wdjsFtx2L2kYu/1
         pLlG55DDSnOHavrVz53XfZ1BVpw1hXC3kefUgDsDU7smn7FeGgWUoXDK6a20MO0biH4U
         aAOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639555; x=1798244355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
        b=McyaRBa0NqaOwLdKtVoDoEP6r4xXif1+SpjSg3F9zgEiqJns4lOXIOf9wCLgsPj4Tt
         rHrj3Tf2HtOeoYpYzsxQnq8NC4uyAYqDiIJA5f5LHbga/kwgyazJcXRdWAwqEVzf1NQ1
         qomonM9O9yzKiq6ws3dQGQFvTMpXsvP4FjQH3qrXhyjcoZrbMi8iXjMosEG6QhuR1SL3
         1ffKQjhzLC0r7nTNnvHVuBHp3kwYdpInL22P8uSzmWy+mhQAsMF6+BiS4WyVrCLAr6hn
         jBjcME5mCVaR8KoIqeQ2WWDCm4CC+8lCCj4VIAhg7p05szKa+GpEophyKtnou5Dy/g0x
         5hAw==
X-Forwarded-Encrypted: i=1; AL+hErGnuMZdtUQ9B0/F4Zg6ltaV/5yPvY3k5J34NJuMStnqp7oVB7/2AFsSFgQP0S0dlE6kvlqGr6WZw2HBLl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdCkaqGlp73HjJ9CGOO2B/gIPF9z/EUEE7eqeMhtI74YOCaa5U
	GX61NwT3Bz/jz5XAAiIEv7txQmI7qqmpKhs/5fcLEmTnn+NVBMSdWFeA7dBI1jbwYA==
X-Gm-Gg: AZFdTZcR/7THSHebrkK8NmzBoPfC6fRJSC9suESTApz+6OIcICxb/TCUHPpaB8DXvGu
	P6nfnauAdFh49/5gZ7SgmnaM2mKKH3cifIMpqSbQHzGj9rWPaGc+ETyiH1pxcedpdOgp9f9AqSd
	89FYfRAu8oHyQfrbAWTj4SjHyK7ydKBmp1Cm0YNq5DANvhcRP20IpyjQe/4ORoC480EbuWB3Ua8
	Po/eRU/z2EQm6OC9k5Zmg0DqMvWbvHsmU5NE1NdiZb+WVIeJ8XktKZeZY6gNbfpTjaw3qtPtI/C
	4VxKH9RWXOq4TMkM9Yi2UnCoppezVkx/4WsT6DWKSPOuA1eLuadwroDQR7zp/pp9Y1caHd06IG0
	MRm+bAl+3aeyd4run1j5b/PhX4G3SxEXWC6d8ORCs2S9+FogkqN5GXketEdkxNJSRtoUYsJolk2
	wKUBckF/yIO+ZQcCJ52b7XUYsniqCkoyEAepW56tYsW7YdQmlNFdWB8lpZH1AMGAJWRlS/jpGoN
	DGhM1ZvWnFkd7AWtPrlHOx0I4E3s+HxQUVVsLSes/+vFu/YaDurHMJA2ondLUuShCxfXEwjmjBz
	cJCoyN6l5MLM/2JwwP9Ps6ac1m6fsNV0xfmIGCTSyYCeWJPWlQAc7Dj2vkWV0rWQBN5YZhMIoF3
	15WAScr/zCsalGxq7HUBZVCbrtWf2HibhhwWB9eqAtZ54PHbl4VtgyRFOE3vxvUIkhhsfINC58j
	7UPbvxgScY4KvMmPV2uGyur4VXig+L33tZ3ryOvLC02ssHVl+60uqXte6P7Ev9+ZzyIHnadL4h1
	t9VDqZ355cNcyQTaN2tDNg6+pS3uwkQSiJDiC4s8fctFPqe8qnhX7aJOxJe0rjbleulXsbYd+pb
	bG2OLO42TdENZPcm+pNug3RwbslsPGeGcA==
X-Received: by 2002:a05:6402:ce4b:b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6cdb8a5a66dmr634457a12.20.1797639554674;
        Fri, 18 Dec 2026 16:19:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sat, 19 Dec 2026 01:19:04 +0100
Message-ID: <20261219001911.4120896-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends at a low rate is charged a fraction of its airtime.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Found by the hosted Sashiko review of v1.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New. The GSO estimate of v1 1/4 wrapped here.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0

