Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639561;
	b=PIWxOlsCNmwM8hnRO11SnTP1pEqOSxY1aciHr8L3cYC+XE1VgtFKd+IQ9zlPe+95fepf
	 8oyXmrazJ9WStps+7MZy5F5fHXcLuWZN3ntVUvCCtEeikFfNOpSAQ1kuzv066qWMTDr7f
	 QEstx6dDc+3Ku/5umYSpFfMYESrMM2FSS70+HDbSq5LOBvc3RN4QI3JUJq3w8dEtJknb9
	 Cr0TvIL0jKUZ5bMsmoTNEx4pyZU/HSiobqRLG3QvrF/aVDSupq/b4OJqYeqASJ5jpG46z
	 vzJ7uoq11AGy7E8KiyaTLfCj/YtxHyzFQcr9kHC+JU9yru3UdKF/HYbo3+GL08s03nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
	b=tFSMorgblD43RLTOPLTBF1DeRo7+ASDIPE0LO5PhRmXGZGZ6+aZclpCmOzRLottWiL/d
	 WJqfs901BYjuF2WZvl4yaVzZZf/X+n9Ci1yWIsbcgG381sGv3YEUOymyiBI5OTml6n2NG
	 riwE2A2X7Smn8Lwoo1oIVu+ztwemYOfRgqjuwsY9yhRYvWMfq7ARDoEH88bG9Xk0lmIxt
	 y+NyzU11jXcE1UNIZ8udNViB0FNrCQvBb71Oiwx6tNgxU6zTnUIu7isEcUopnjNX9jrOg
	 i+49OtgBWNmluyfA8I+PoLtZwV7Nzvubeta2Nycgbw5F+hI85zcgwKBXZnRacFVMJKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hhj1JBaT;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BC4606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BC4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hhj1JBaT
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2695369a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639559; x=1798244359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=Hhj1JBaTK0YcZndzvzMdUeozvmx339Ja8k7ONUXylQKR0zji9sBuOl0LzUE3GuNswL
         vFJ7TJMMSHPWLxVY/zcF5SSvhVdbd7f7GwTjTrDzVhAXpRJ2tODABEk36l36y9tcTCLu
         USt8uf3On8o0Jo2ft8oWcFawJ3pZH96DOiocQIm6JmS0vNusKS1aQMOL0dCZnhny16E9
         55QopmGIC7WrIJRrc9RwAPozyxKSKRoi6bGp4WmQTiSsr7zjAVAoajB4ySZ7d26FBe0v
         z+SWXmlr9uaU6fKmDJ1m9rCLTq17xyVVE3t3eR8ZO0gWCSiipVDM/9FH9/7i5HKUwOk1
         zn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639559; x=1798244359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=knQ1Id3y5Yju1eBbH4YhCDub8IaxPHDRbVa+1oFBEZs27s2teHWSwhbLrGsBO+/jk8
         3dCrZyJrXervtYSdBG+JPBKN/qPJlsheCIyHpLZpm2O5iuZctHSl5VsqQya2qNeVIN/m
         hTtdqD3ospNTe/HIcXHOGV4hdhhf5XgjcV27Dlff0ePQP20MCglB7OPqrjAFZ0bY6lMc
         xUbULHr1UDEEf/kTf3xHKfSyY0gVXLjXK2RX35se00qCU7XS02kfgLC9SPw3aI1bb/cy
         DEAf6gLxKIQ6dK5bHel9JOG/PhSRvdX+JOKCdnQtHdw0VWf8SS4p8BjjvFP+ZwKxt0mc
         eVpw==
X-Forwarded-Encrypted: i=1; AL+hErE/gGMS+coE9gRVMxachp/dHoppW5Q4MSl0i1e5QOAyaTm8D4IQMTXYfXUPcIIUF3j+u4IrjJc+QpyS8DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/VAYCDKBUJmoyRbb57LQTvwuSsqrn8KNwoZ0k3TLMS54WDw+z
	ji7mY/xuk8cv/yok98aPnQSUm4sR4K3e2zI5NPTt2chTuTPSitivwHb9CkHQnkYmmg==
X-Gm-Gg: AZFdTZdv1TnzRPrdSZ6ODP0B3rKc2pGswZAPJaUyGNk7JkP1mPnBFJnYAarlQmfv/Fq
	tW17jEB3QfFwtJP3AkhnzTXxBVDGhWiYAZfEyQ0lWlY6f2g4ZAzXEKjr48e/zUWk9MTRu9e1VmA
	qQc20Yk0x19u4gB1+veSQAe3KKVc5eJmJMkZ3mYrWvZ/fDH/mtZxk3H21+VlpMtF54mrVmHkwYw
	+Cff5wAFb9+33jPfPHfPv3e9/HkUixsr58PWTAyx1HLF+BkFdZkZXQ4T9MQRn4sCVHi8+qPv7w6
	WJNoVWn5NtgtgA/ECrp83oIPXv5mAApfwtMm1L8K8l7P0w//LMxpxudUubu2KXtd/oZak/SXRbC
	FYppKWBkZPhu8lJd2OkPC/NBwBGPbjxAJGE2n+wCzTxaksGFwOy1Wmbm7NMHYq098mOqFEOJ0pK
	T3ejNKXoNU+vF56zJhF10C70Y8ROz1qFvWC88Fd89TFsXmO2jFAjJ4S9TShSkHZ+fYHS8OMRa28
	uBzWGx/FEK9D7+WxhN4yWCv7zChh6EQvAglV/oS3CmW6nTqwV3/5icHRlXMUPcq/62aosJzlOOd
	oJY4duY+PWFuqW4nPNgkqG1r7zpG3Tkvb8aJ9oj9XJAAOkks87WJLVJKqMx9vzlFSKT3hiszXsR
	uGg06XQgQXx9lVk/ZBJpIaBvemzizDKzWfro1k1/YK3SBVl38KhpMWmS3KSFFBzJ2bY1PE9I/9W
	urbBcSwoaRD1alebcaMMEE0pDS9eLyJVuL81oify+kzsX0Uj9K7I+6oQmYW/zS3DfT4i3snQuLc
	r8chSWmMGj1NUQntQdCYZLAIVc66AvFX5YeZtCcxntSr9PzIDiPfecsXyHbn6CkaVC95kUdN9VD
	JEhtJFndLMTfe/zPbINjqzci2pZVE8TMPw==
X-Received: by 2002:a05:6402:234e:b0:6ba:728e:2d1f with SMTP id 4fb4d7f45d1cf-6ce54a9d7dfmr15018a12.19.1797639559020;
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:17 -0800 (PST)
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
Subject: [PATCH wireless-next v4 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sat, 19 Dec 2026 01:19:06 +0100
Message-ID: <20261219001911.4120896-4-julius@bairaktaris.de>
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

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..241fa53a75ce5 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1425,12 +1425,12 @@ struct ieee80211_tx_info {
 };
 
 static inline u16
-ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u16 tx_time_est)
+ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u32 tx_time_est)
 {
 	/* We only have 10 bits in tx_time_est, so store airtime
 	 * in increments of 4us and clamp the maximum to 2**12-1
 	 */
-	info->tx_time_est = min_t(u16, tx_time_est, 4095) >> 2;
+	info->tx_time_est = min_t(u32, tx_time_est, 4095) >> 2;
 	return info->tx_time_est << 2;
 }
 
-- 
2.53.0

