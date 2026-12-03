Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315712;
	b=DwaJdw7gUmqxwCW3EEBVD41gvEg+8y3DBp9ImZ9YeRUmM7IBTmAA90hDrgdjkw6ARkec
	 avP8knT0odjYgEB1vTLfjHMCRZysLn0EedfjsS/bCm9nHL9FRXTG+rsbGRMIHNNk+cu63
	 fdFzwrKAgL9UKjM+dkw9ujsl1ZlVbIMXrOJr3PgktDLKmWzGqjwnY5flW5w0ahaUWDduK
	 qUuHkBnUKe/N3RCpC6sty+33lNeo5GhU0D2cIcSY9Jjqx6LoscztWTC4wYDb/a0gXKms3
	 Ltv8EXz5+qBDA9GxZS68Qi4Z5vUDqd1BvJxjzkw6rX6YmnIGz8ByPOnDbtkbr/NEKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=EdW3nRzMBj495pypdd+UtQxB9gfc0dat0oaBdr7VZBY=;
	b=K13ceVJXxEqzHSn32ie8hu+CfH2U4hMowwVa1T3qX9BVZgrqM3+10RjGwBzRhpy6y4YP
	 GerIvlsh4MljEhIDpoRPtXbVvL4P3WmqKOSgOqlBXMNtGBg3Pvxad59J/PTmBLHWHNvJG
	 b1VBNW1/f8JvSaUCiqv+XxWl7ieKkVnvALDU3rZnW1A656WREQt6kDIKXvLI9zH1AMM10
	 90dDbll/nEfvW1DzQtgqe7j9J3PWN7Tlc5LAGQXsao3dDbYIEmzu56y6pVyaP5TqwEJJ6
	 ySuIwiw3Zr5wWk43ff3Kd+qwa+PpGg9DwYFHNLCb8oTPvu3r/9wK5/B2/nKFzM+J9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN1Ge6es;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F234606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F234606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN1Ge6es
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso5136196c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315712; x=1796920512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EdW3nRzMBj495pypdd+UtQxB9gfc0dat0oaBdr7VZBY=;
        b=KN1Ge6es2c3h4aQRdaRomxcgLyE4NAXRqdJ3+OZ3BdktJgZ7R6a2fUvutwTxFFza54
         HoHTje+EU9f0wkaZ7b4UrsFu3trVoUHubI5rf8BGm5YwdQ1NZh2QtNLzHscmslUFeWTy
         jjfS4MtcHFhS5DjYar0Xfg3YJcVgN7zKR69ykf1E1EtnT/flC0lkakEnJmTcHWQCY/wz
         ueM1cIfS4idKFXkowcMLjeeEDLkbX8x9KMrwvB/hZ6Jbop5J+Y9y8N0Jfo2VUcKAGghZ
         ntEXKXjVBgTaemd5ViarSF/X6D5A3JkcpMaAd4J8m+7e3q7AukL5FCZOXloQZ6yKEHL7
         3v7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315712; x=1796920512;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EdW3nRzMBj495pypdd+UtQxB9gfc0dat0oaBdr7VZBY=;
        b=XhDFg2G97sqgxDkWx8l1IydiiPwGKVlNSOnQivPuABnHyA6D9EmZscjd6a5MOfUAjh
         8lOI4tGUzcmPlYzOCS7ehkbcQ4mBH0dwxvBSecDr+V5hO+mK86splLNRMEPH0JhCsYV4
         OYt6jPIbwzJ4eQTOGvgMCKoORFubu4cYR0AuvBz1Ypl46NeVsXRWvAHx4osPC94pld8n
         TcQxh/XV1nK9RNOWO6okubRQdAo7IbQUjwqNvstbCCDuwD3ezqINTIKZteb1YQ62cC6Y
         dcS3kiBjPJlw2NVrQfX+h7vSsMFnTn0uoPMocXcjNwC8X+vS6dhyRxDu9lu8GsclvZe6
         LE3Q==
X-Forwarded-Encrypted: i=1; AL+hErFfn1lEVzYXPI0Qzz1GlshtxcJ7WjFu5CsBLH1bZiJAiKQmHqCPjjh8jBljUy5LLBF5DoqGo8d+7VqK/7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KOiYPlHjJe+jWLvxqGVSyzaQXc+qFN2+V0TI6Dhlde8z1I1hI
	TEEPnCN/OU0dpIeDAvDR9R30QwV4y9I5acjLq1VtmtyOqdVawsV50mGvErdRYA==
X-Gm-Gg: AZFdTZc3f5WJXwR0BDJCTlTVVMpUWchNd0MfgIA5QPzBLPDrIDtSVEtIB141i77YTV8
	jgg977qhwUi3Oe/jZJlcH5mAl182t2x25ZuZMRUHbJ92+Jkw5b/pKb/68JWPBA3dKjeIxEAfpjs
	bEcycfJgFSutYND/X4ofoW4CmQFOfw/txKkLXcsETVl6QZ5d5vAxhdnv0UBMjscdd4CgFWR3Dri
	SBIw/7DyjXR9VchaLqp1J09dw/u7cTqnQ2jLTW/q/JBfQ46HovdQinf00XHZxvL3xvszA0R+5IG
	FPenwCe4+uUm2bxWCRmoAMlHS19OzcsxXr8PgnjQY4JndSVzYj6ZHoqrE9dgi2+bQ70NHR7mo8e
	VvU5ihr3CiEVtj+w7ePRASZs2FV1zDNOGUG1Kxy3G7fbox/SD8oIn3D9fn7mhx9aUwUWIgpQNM4
	QJTn5//aDjhh2TjCIUIOoqm5CFg+8soo9PDA+9glkGESVpQEYnzVWZXU0rY5NfeAitXLJ50wMVK
	klqfAym3dOeuJehE1yNAueWI3HClu1RkZ+53hXZ/dPhY9d3/aAdahZwVe9JLW25hmwbHO2yivwq
	dzPRKYSzcsdMow26
X-Received: by 2002:a05:7022:3f01:b0:160:90a3:ca8c with SMTP id a92af1059eb24-1b55689f73amr49738080c88.7.1796315711417;
        Thu, 03 Dec 2026 08:35:11 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm49706915c88.7.2026.12.03.08.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:35:10 -0800 (PST)
Date: Thu, 03 Dec 2026 08:35:10 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [BUG] ext4: ext4_htree_fill_tree() reads '..' outside the dx root
 block when '.' has a bad rec_len
In-Reply-To: <179485814813.2717208.11773019866458970526@gmail.com>
References: <179485814813.2717208.11773019866458970526@gmail.com>
Message-ID: <179607220160.564813.1157455530957726584@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ted, Andreas,

Gentle ping on this report. ext4_htree_fill_tree() is unchanged in v7.4-rc5, so the read outside the dx root
block is still there. I am happy to test a fix or to send
more details if that helps.

Thanks,
Kyuwon
