Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307749;
	b=Gs/4LAVjBUDpFOb9S/kr8bOTQXWNEjupr0MmO9iipqQ0W5R4mBKN1JS+Xr26SZ4iBhYN
	 f2B4x5Yxk883wJRZHdXEzVCg8IZqvbd1Gns5rMF/PbASAlusf2YQvb5Z3mZHxvTBdSKyi
	 xZm+syBIIq4CCNEdQ4+nkHnbwFa0morxRT0DCvMBT9U8+SE3eq2G0UWXHpwhxy+c06b9p
	 8/xBlV2m5Nk4MQ9a2bjhgdSKBvtadCIDWJrAddifTXQBg+0+/QedsQyzB10BBqWz5CWtP
	 C7zSZGgLcHjO54ZXUMRxhVC8lbqbPFliqrWxVehFDFGsX7Xc0Svdqdw/gJUCqHcsquA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
	b=UxN2NA7QU0dKSR0aQlg2aNQ5zbMyjMfck9x41rACDmj1Xjlw0iXdw2l9DzFRRUoo6+od
	 jYnEjb0D2x09JqVfWUPnjSXunXNE+W0+h3D3PnNllj5EtnQFCLptdWvNmDOjZFowwtAIQ
	 MkbzRjO/ruaK15d66GF8l7p3h7c9uMx3aB1BCkyrfdpW1P7RTluajTwtmgqH3Ue+mNF+h
	 PiN4JGzXZIQQYpVDDobBOy3s+EmqAAY3OF31mZlQ9zCX5DE4q09/suHfKkK35GNO2rq7e
	 wVbSXSsDpm8ReCBuGMNJBDZskQLwvgmdfMuHVwr3a9ZcGEXvFgc/9l7l7yg2IIgELZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAF1606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so3057231a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307749; x=1796912549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=KdYi5WMrHdujWmfs+sl+IsdtqXOU08/x5LsWrbq+UWjnFRM1E6221Q515Bvy0NfjXX
         yD/rJrQ/5ipzkgNGSxk6ykdlNgHFnan5IYKeEPo1xInzWcQWCg9ra10C/zDmnTCbrI7s
         DMjo3T7Q+dLxLmhsI4MWNDlp5iJkpEFsJAwQSVFXc6dog4CD4DQxjCen/vLnPcrcTqbG
         sOcgon2wYI2tk6sJJq0MM2HRJIceoJHOxys2hvqswzx/9BRtnG3R8pN4eBD3fON/+yjY
         6LG6A38sprJJ4i8hfP62fC7TnQhGK2LoF+h7FPq8Y6E35PNZ/nRo3wMuJ+O8DVokzeuM
         PLDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307749; x=1796912549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=rVU/DDkVSEUlpaFTj/3QX3N6MVYSOCz2gC8E2mfPViUqqKM15yrU4Emg0iqUJGH8g0
         HNAEEWN3V6jkfWTVDU0oY5OO4gBKeqNwuYelkcgRNkLpkzEZplPO/I68Ikxv4/eJDPiD
         /LLNMwC3XysMeTFi04OUByxRxhJCLmirwKfA1P17q/5RXHNSI0Eu7dyBzfYlaTIp4okW
         +x0q1s35OArAS73pxnT2/MNE3MIZkZCujss1wq4qkpHVFRZ16eJQR2OqHlMCrMUfKSkD
         QmtVC2xHrIThq4q7ZD3vAnz5ueD7mSr/V11dqzXIHKl1jxqChin+cNpN4xtuid24WsOD
         yvrA==
X-Forwarded-Encrypted: i=1; AL+hErFBRebGl4NrK/VnMjDcygC7I19yHSBagrlPT5Okn+Ie0c/HAZ5AJkxmb3+6mmmdDPdgFlZM+9qbDSOaNiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/6LwWWkiKZx00rIhECowToVUbJTH3blwgrrFy4h123qGmSoPd
	0IuFZYvWGlugwFdxjE4mkYVMaDmQnLdg7BaMVCEEEyNVeuuvePCxvRw=
X-Gm-Gg: AZFdTZcPp6Cs3Z5xTM+8m7Y9aEbXhumajbEExOayf5hRJb2vRDqIav1wHbnWRMqcPyk
	eFedoS22heZTs167wO3VXZzo3PdvYObOYtrFqlbYVIWV8GI/AkceyGWJMpQISnSDjDTtHTNd3lw
	6qQNUmM8RkD1GeJtU5ZnvtG69CStv085kgtjO2/IfTYJvOczgs46gb2HO7vyVAZOyU6JOcpumq+
	Ydtp9mbQDlnL+CWGYrjynqhX5wvcGM1R/bLhfAhXo0fSBAqzzAyncCmR2T7z3PQbpDa47lgN+CY
	M/2Nia23GM1JfuEwvxHRysWnglU4V/MjFglYQT9gMW6doLrBZYuXIHS1mvoJ6HmENG3rDVItF0L
	IOZ+0zkdjhZNFB4mYewDmej2rsmp0y+AkZfuRVF8Ix6SNCmNW+Od/i8i2UOZ5guVwPtuWHLgfWk
	DFrTMkalFi0gF/G6SGSHkLRfbzgpIwUaXSTxAzElTIzXh39Cy7SM53uOl7liAdTN1sg0LL2ezDs
	0cuiULqWnYciPGkQgf5mfYBKUs9NQfMQ2ycVU4kJOh7mqxA0qytR48LCbOWJjnAk6rZK5M8MUrU
	5MTPNwGK2uoYJgHTCxRagw==
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr42243987a91.56.1796307748691;
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::243:a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm4598064a91.3.2026.12.03.06.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net-next v4] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 19:51:39 +0530
Message-ID: <20261203142142.15883-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
References: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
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

v4 still gives the qrtr-tun test endpoint node id 5, which the AI
review of v3 pointed out can be a real remote processor's node on
Qualcomm boards:

https://lore.kernel.org/r/179630210271.3146.11727363632224442979@kernel.org

I'll send v5 with that fixed once the 24 hours are up.

pw-bot: cr
