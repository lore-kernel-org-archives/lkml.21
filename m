Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377644;
	b=YikEfRuojPyZE0rlojAiGAH98FbVN4F3X0F8esUJOIu/DgNqaOi2BDFGdOC7mIW5IcdT
	 Scw93BFn2pawArQCFy4snub6vCvZvRAKo2Lcq53QoK6JZGCjRukhIKR1CkPE5I3T0osw5
	 qMX4JSSsOnuW4U5/bZUlUojBb0sesI39yf17/y6Nsjb5wjL4EvpCE3WxC18/jwOhhUSpf
	 Dm8exZCVUoEDcTwBC4jc8svrq3wvhG5DG7ekxB49o70a4p1My1s30scppg/upv4qBMEVO
	 mJH9kDpUBHNWIZquAKdIdkxX0m43GVfeUMtY2Xu15kzoMaCdJqQl7JZy8pJnErqttxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pjPpSgsw2BDBExDSB2xQRfXDDld1kjr/N51jmFzexdI=;
	b=l3ISY+LZMGJv2Q3r/WUD87QZlc8TPsZ2IVMoTJLifnw8/SKjuf3LRTGDzLQzRpzap1D5
	 DiZSkMGl0w6TWG0OxN2yZeZZz1k2TMGpuCtbxWEd7KHExv/y3dWqtU/i8UPmXhJLB1FwB
	 mRfDgI57tSulPdCkkvp1Sjqf1uu86CqS7SLXF3z8u6tLlaIQ68oifFKRHSMBzYU4fiLtJ
	 Sge5CZSNjh1HEH4Wy5wZ0cCVhbNaB0dCqmfrDs8eKdm57F9kvwXIqNahNK9wO9rgu3Dhv
	 p/Ds8aA6p+UntztwwSd8KdMM6DdLONfRB4BUTlUjljLcDMN0DTLnSIkmCrVZ7qtTNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHAiFjuf;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F45606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHAiFjuf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8685919eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377643; x=1798982443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjPpSgsw2BDBExDSB2xQRfXDDld1kjr/N51jmFzexdI=;
        b=oHAiFjuflzkhlHOg/1VK9/Rev6r0xKQxW2d03fd7nnXP6fp5qiTvIwUI9HlYD/0XTh
         N78z4cTjKy8Yb8aCidXNRK4EXd4d1H9v3h8uYSO2aObQ0pdReBMMKqlb3Hv3KxQ3O3Ho
         J0RDvWZQJIhopv/DvKe7iF7HXex5VBe7PTUPHANJBu3Le9SSj91MGDrZ//D5robW/OSe
         7HV4C2tmEKNBqN9/AjOn+KRol0+dv9fXJLpiDrXMm+fDnHzDGPkKvKpsQHY6ZxZVJJpR
         ++IfG/Szr1Uc7hu/vR36t+1eCyJtfiT2DdYwc2fK8xT2rt0ifE5vKLAgypb6dKlSYuVR
         S0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377643; x=1798982443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjPpSgsw2BDBExDSB2xQRfXDDld1kjr/N51jmFzexdI=;
        b=Mieewj/IvDfdPG4oVyke8CSA3iUpn3lwzjJhfn3edODvFdXKW2yUkoBUXyw64RWkb6
         nFiFRCBPA0/2COW2MblL8MjE91UvRpejnPhzk+kkIgCYmvmRaWELs91oF6OX7lg5K1IC
         FevkBHwO9D1SJIxVQ7vGqsA0j9FePCll+H8MzIqlmKooQhBS4uGXLSnsdBZDpnBDitNb
         LFXT+V6aZrRc2Fyy4lPPEHAtRLplane+X7jrT6/OGZsp4/glea1nBrZhBNzX7gyi6yhk
         OgdTCGZ8b0Tcq/KcKBqx1qQPqbo2Ue3QAhgpUTzwIS8AZ4jTkYMSuLgJKno/DeqyvP1n
         orVg==
X-Forwarded-Encrypted: i=1; AL+hErE7Rr+BqAk12pThuo7D1cJPxIzSxo3C1zaWHB2WPwrTaw9FQGpLQ6Ssbm0LUsJtnreIKlnNKVI2umR82hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT4Xu8sO1IwKv1hU5MN/vODfsFCHu1+m6xlr6poIS3a6YS5LIa
	ikYrHv2S7XOY/ASumB4D8vzwa+Jqg44XjXzaDiOcx0Ue7nM1MSK7C5ugQGRgoTYpdhU=
X-Gm-Gg: AZFdTZf3QcS6oyWtKfeK8tARMQ50DRrXcTUqz1nExvaSIenBDcarukpYm9TuQk2CawJ
	ui9lSphS2QYtHHTCA4VkNuIbfduMNNXgj+j/6FBcGwjTx6VQyyzeeet4js56ysNj4FFJrtA/7Eu
	12cRESSzpCTfjQ+XjJOc8ZlsPXk2kVS3ukbCR50GJR9x3CMuxetxo0sBfKW5UmWc65zzoatwFrs
	e6dJ9yehe18FNdt8z4V97/BidsqQljee4AaZMOnmjuKQi9ctg7ZbBi2vJOsPm/pPjbBM1nZ739M
	4JlfDKiZskiIqQ8ocRRCcf5XnsAnIWq4y5ABAwGOAbwi4IaPBlR8UwUOkIE/0quoAWHo+OGSF8C
	oqM4cN9xZtrdAjGeNv8rHGKqQN/WpHYBUSC/LNqCNFc8jlTgjoHb+eHccwzW+pZB0Cm0P5r8TTS
	tAAKbpBERZFUjBZdi2LlC77AULAIKMJjiSM5sNy9fjEjDpXmVgPZmGZPMZ7FRQIL9APXbgQNY31
	8o6gm6fP83/nmtXIJSRtRx8+61zpAKEaYUYr6qHvnuD3gCrLT18tyUCP9+UyYjevx8b1IJNjaFO
	JZ8UrbXSHw4AeXqwehajgwtosKPe2O69CQdPQbpazWXpsrNYGyMusycjMVjzS7katXOGuBUPjzZ
	i9yB5S3TLuETT
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr21232008eec.24.1798377642649;
        Sun, 27 Dec 2026 05:20:42 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm50567924eec.16.2026.12.27.05.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:20:42 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: merge overlapping free extents in wnd_add_free_ext()
Date: Sun, 27 Dec 2026 18:50:37 +0530
Message-ID: <20261227132037.1634956-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105082550.1503111-1-wahidzk0091@gmail.com>
References: <20261105082550.1503111-1-wahidzk0091@gmail.com>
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

Hi Konstantin,

Gentle ping on this one. It still applies to your master (3399c233482),
mainline and linux-next, and syzbot's "WARNING in wnd_add_free_ext (4)"
has no other patch and was still hitting it earlier this month.

I am happy to resend if that is easier for you.

Thanks,
Wahid
