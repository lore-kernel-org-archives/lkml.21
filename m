Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095883;
	b=yOH/E4lwJg6LlHedUlKEu+QczZuyExjyiWzmVEA1eHx5vJHGPJtcqE/eqcvIQsRsIjGS
	 hqfdQ1Z5TrCcVWcQwIOYhrKPVPPMg0WakL6/z5kQzcYNeQUa17nQRWZlyO0+2tIJP3Ekb
	 Kdn/+GXHPxX0g0Sorr5gJ/Nv4MwY2qsipNigOMzV0KdIXFDCRqFPa0jb/8XkA5X9PDMeW
	 NxYDZuylzswjzajNQmMg4BDjpGg5FNAqg/kR8yKBESadhnI4M1oGqwQ50iJ8IQI02wkZc
	 DK11LaVLH+smTGi8NOptRVnPuR9TeGiGrlFlFsSfph1eWuHgToqfbqRg6xwrrshqPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
	b=rWSaVbIRM6MSef1r/q5a+7hN/4hLz/zbrHmObCcAjE3IhPlSg8t7hPLk9mOQO5vbqOCL
	 1gMGDdMDaoTqFrl8xNKAMahb63GBbHowxgx0rWLfbVFQpo3s3T7yl/rAG7Sawy+/f+nJ5
	 aF5NL0bb24nOKHAd/ThgKHQlBzTV+20HY/l2hmTJc6t6OGFFepcaahf1LDjx9i8CmPglZ
	 44ql+ZhhZesJLh6rvqHiXcajKLB294JiGve9Q47va0ImBuhy1ms0qtZe2Xu/5y3f7umYf
	 QPcDMqqGFfgP+LkkLYC2uRhZ6dCaHWcf1cEXrXfbCG1d2aXWL7zPurblNuvCtnk3o8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMxZ8qbz;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871A7606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 871A7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMxZ8qbz
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a07078200fso5932180b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095883; x=1796700683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
        b=HMxZ8qbz4o5StcYwkx7qUXxst66RKMG7o5hMoRzQOKGXNnnfOc7l4cmPGB+/haS4Mr
         a46bFD5EZ7jpPtPIq//l4rCfi+E99Tc8CmbiPQVOAZJFexWQ9Aw99ifp7y5Iqmo+3DTS
         5So1svxIa34TXX95crzDd6LKUI37bszqygWgmG9qz9viIIR8wTFshCMm50uVDEVljnR8
         MWEAV8q/zESUxmqUgHIn7fkPA1IwAhyMgUQr0gmmaD9P/labclfkXd85Gie3NXeywFkT
         R1w8OmcfBobmB/hfd+K2XptHUAu7FTqw8vK6LFeuvZwVZXOreMTS3wtnLruaL33o3kcb
         cjPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095883; x=1796700683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
        b=BolYUcTlFz6YLsW8hiWMs1FH6rZXEA2mGtH+UP/SVoFo1jZStjGDkDs2Ug39LTwyNG
         6cZYxkQeI036oCTrPv64D2f8GYXoRje8CgZy3RbgK9fKFFCoZH5GJfmgrc9mdZpku38a
         P5d8Y8j5CLCl3onp+6D4oF7mGypG5aEyKExgfpVTv5QrEJAuQ5gQSVBYT5SOpjH9r7lF
         ug82zSC17M37Dn2ldoI+CEzpUE+4u30AiyZWjSZgtE8My2Oej2WtVWo1cAoCrEXJJXsw
         +pzgKvTvjscYMSyC1+WZljD+6xuieqlRzr69Z/d1kUNl0QXOGchqIjLev0XKcWjuwmgc
         +WVg==
X-Forwarded-Encrypted: i=1; AL+hErG+25H/0Rk7z4O1EB6d9m1ByduwxnH7nEVfTQrZsjLYJ4J4+/GJOUdStjuz3KR8vuLcHmX4ZArBaAL0yko=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3v3ZUYDPDfsWR5hx+WKi5cGX/cy7dDwMs+kSBMWV67VfZcHIS
	m1TBy0EJzNNM0Z4SenKlO+2YPp7A8V7zRh+BWIFvIL4XR4kdBLB5TR9j
X-Gm-Gg: AZFdTZdpsK51DnNedg6O/dTqZ5GnTrLa8GObGzydH2Lm23hrcPQSdQKYypA4IuTttxW
	2/N8Ue1bIBfFnsmZtuIsz8QpBcGnu5WcMrNfTgeNzn3wUDCaDrzovew2prvs1abdb+zyp3aXHx8
	d7OX4bZDgpvR+ddvIKk+u5mIgX8etd39Otp7ImcrU2u65I9JNXBSo2pBIDjNibZhWlctxHuS4ZW
	3V5L0l8MqsmHNnJRI5FbIRJfccqKSK8CuZznbf2KVf0YnRaTBQM/Gj3B2N6dbiXOTsmkPQHOI+r
	RSRx/1GUHgV7RhdN0Mgj7riZTP4y2f/m+gk7IrFqS4NayfJjJ9VZvNrMxmZVU48wx0qC7JpZnAZ
	afFo6og0w6ApT1dO4WwpjDE+P+Tr/NXqsvMPIEWKVG5G7Z/m+v0C4KJCAqP1+xaSTLGBctjROfY
	gkhJujqCXFv5KlHnHM68E2KV6ji6PelgT9+i4pO0mxdimEe6LBFQ/SLMVvIWWsYptIfKVVIGX5K
	tZFk0l8X8X9ZVn1Q3p3oeiYBDUFt2I4Meox39RgLJ/OfZMLnK1E/O2sBa1sVOjgFVfZgBdhBybk
	XH5gUxFgjQ6XeIsTRzEeDGYPYQ3X8FfQcQ==
X-Received: by 2002:a05:6300:614a:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-4014cb3ef9cmr38897832637.24.1796095882785;
        Mon, 30 Nov 2026 19:31:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c29sm18800117a12.1.2026.11.30.19.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:31:22 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.clark@linaro.org
Cc: leeonion.muyu@gmail.com,
	leo.yan@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	robh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter per-bit
Date: Tue,  1 Dec 2026 11:31:16 +0800
Message-Id: <20261201033116.2453769-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <"3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org">
References: <"3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org">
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

From: leeonion.muyu@gmail.com

Hi James,

I agree with your analysis and suggestion. I'll withdraw this patch as well.

Thanks,
Ping
