Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610327;
	b=Ch3knQrJY6ZJmcmkOj5rBNVrN0z7G1AdsLp7ICeGH0Z0JfcZS+GZV4f1+3mHiSjbkLoX
	 XyzsE9i9fBYdujNpUFoMS6+s3eSqehYAurNu9znMzDe8i8S10mGdNHnfPhaJZIL/6MdJw
	 qePWsdXWBV/CXVfuGQZ3y5uBBwJTYFMC3vwnB4qa+2Edaeuj60KTELFuEh9pLmLYgivo5
	 BLfDTMLVQBGW7gzrHbefeKR0NTUF26416Dhvd8DIpkRlUdqinzPidGe7zkLuMXz1W84Xs
	 Zt9ASwiQMJCQEudOgw18dKkEt9UTEOEzo3Y4LfiEfZTpFWE+WUpG8N7fALqOoBJJRZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
	b=tR1BOPlMywDqCdy/Y1pAeWrGdGvsufRsqBT+YEry8uT/JmpoJrD7THhrZrfQ0YDRV7SS
	 B2DZ5bZ9OfEU3ngx6S9RidpuPLszGac/Uaz4YTUiU1zgLyladcUXIYlwmHW3rVmDuxaHo
	 /K6rq0p8BqM3BvpX1A+SJIPeos7CbeJVbgggMp2nlHhXQy7YvgiWn3/1dR8s81BBUojA5
	 iJTxGQD8IQu9JaMOOFocg0svJzeFcJldA4ENurYDZJVDZ9IBe78dIDNf+rL5S4l3me7HO
	 9DfklRO04V7Jj+mNa/YlUoAo9ZeqK0X3fN9dxcrpg9QZBPpcP/Bge711DsiI9J3i5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="QfU0W/q7";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBB8606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBB8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QfU0W/q7
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567956a12fso382250866b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610325; x=1798215125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
        b=QfU0W/q7M3uB0yvMtTBZ5HQQis0DdMadB30hGV1ltk7z7k7316Eg69YMeuTWhnCFbh
         RMw0oT+K2OAkaNckWty7mkVzwHsRrcn24Y1jtBsgSOY4i4IdzFM/SXHOFU57pb7XW2lN
         J6/ilRCfU0Af6reLTbiwn8B2TIkk10TnOuHVq60Jr8Y+p4dK3LvOSCcdU9I0QXooCyx/
         NHinj/lYejcRwWd/n2x9ncEuC0jEB+RvY/9MjqVTYZ8QwLGMjR8m9/z742yOgg61qi+O
         g+HVu/F64yYFWuryCnjdpSk32ma/yuaPEBDm4ZRGiQOVFa7PuqSswmqesGkvl7BLvN+m
         wM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610325; x=1798215125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
        b=YOi2kkYfoHJ/tAxTR2m9W0KuMe+EB2pjG04djs5/TG3TnW8PEr+T4+UxkMZo61xBob
         DY5iY5pDXhQcviKs09HKNdr7lDHFfsbPLPJ3LG4r5NF9qhCIADQn24AyXQtJXS5Oc2QC
         JEU/PtCUgbBk1TBlponNn0OTzqtunJsTU4scPEtwhbmLTXIXylAxT3YByKZ61KQ+S2fD
         TEhTd7XVJFwrgNucCErLHYaQEUke7RBMaocskr1h02siLvxD/bVJ1s35Jp8UxbOdfVIo
         h4N+iQDCzWXX3GEF6NT7A8lPHNA7UhVRy1JuKnGiol7Zk0ThqfxyuhTvVw23WPejizI9
         05Cw==
X-Forwarded-Encrypted: i=1; AL+hErHvMKQlgZcamw4QienZqoirpnMJbzTpAYsG2Pq3sh2jaNTN+sVPG910N0pLAGTn6vi78usuGi+kj3v21i0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR9Ck1YZuultZBWG4r/nulEPnJ+VtZxvim72/ewyyXkpiEbldI
	pkbcNjCgnKva3I8MZ2HwHi3kywPKToqg5t4EB9Bom+E6HWmkEhA5FTGcIo7D/zQH8A==
X-Gm-Gg: AZFdTZdJjH3yCvtZsRjE8myPqh4WgvqoXd7hNLZ+3V07zYO7mCTxl2Q7XLCHJKf8lS6
	/HmpvTbKefDeKqVhumgbmM7/1PCVkB6IBEOAVEwKB6kSg7Aqm9C7u4FV3Fl+GxbhgLH/i7fBiM+
	rOwvG4EExTnkJqSK1ySXb8Joa9FYWfyKhRVMNlljvbdfjgkjYdTWGBPg3qqJZWABCtCWqfdVzwg
	hzHOU4KLOvJ40ejhxyLY8B159bjRfNMSO1DQspCpKROJ1t+mdg1KEB5hCrvISKAdcTNLvrDbFqx
	BJxEue1rlB7yTXZX9BuXe2HkXogNyZXs4EopyQaIFt7z0zoDWiw6TTwaEXCf6R2Qkah3/G/A5eD
	0sQsEQO1p4jtafadmxBOaDZjcNKQ/OzKU9AC2JM+EtjKEO+eajqBs11Yo7vvR9p6m+QOqVjyPff
	/U9F1w2I5oWoc7Jcx+e+qcs/Es/0UKz4YxIVUSsB8HwFYcUVh9nmt7csC5YDE2/EhPNDEmGnrNN
	nNkVTj3CPq+mC531qbngoLH8oPnrqL52a2IPRUI/KssiJf8LZGX2DOE3Wn8WYuqR6OCTj2w4VLe
	szPV37NRdjqjizZyOCOY1VxsKeARcM32JIHrceT9XhLuQzGuZ5n0LzOgZwGl5XaROc1OpfXkCk/
	2RLfy15Jcym9jzFD7vwV/6zHSrBB9fDk85LOXIxITJ55JHYN4hEqiVIF1BWbKSyjLK+BqFV+y+A
	z6KZaYqfntdh5+tkqN09w4uDLq5bcPKmEVNdW3OBWrSEa3XN99V/K7wiJZkNfePK6CsRPidbaM4
	mije6uzB5yyHl9Mw+yPjwuqLajYFJoD5LuQRqWLxpe5BzVHsieee0Z3ogHAAcGSs1J3W1cRysJy
	uLIwNiIw+bd3AGiL3QTdtTXjiD0uSVqRqHAaPXurM6doJhWCmgeVvR2S
X-Received: by 2002:a17:907:3e0b:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c56a35bcea6mr452796066b.22.1797610325168;
        Fri, 18 Dec 2026 08:12:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm277869766b.70.2026.12.18.08.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org,
	johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	toke@toke.dk,
	nbd@nbd.name,
	christophergriffin05@gmail.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com
Subject: Re: [PATCH ath-next 0/3] wifi: mac80211/ath11k: AQL limits per station from its PPDUs
Date: Fri, 18 Dec 2026 17:12:05 +0100
Message-ID: <20261218161205.1403351-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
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

On Sun, Nov 29, 2026, Julius Bairaktaris wrote:
> mac80211 gives every station the same AQL limits, 5 ms low and 12 ms
> high.

Johannes, patch 1 is the mac80211 part and applies to ath-next
6c17058df513 on its own. Could you say whether a per-station limit set
by the driver is acceptable there?

Jeff, patches 2 and 3 sit on the ath11k AQL series v7 and on Jose's
TX flow control v8 1-3, which are not in ath-next yet; that is why
NIPA could not apply the series.

Julius
