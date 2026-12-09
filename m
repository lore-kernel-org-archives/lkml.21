Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790431;
	b=duLOZrQW0WTLRalT9V5lK0Ab5nvrMMsL32aLZCZiF+G8KWK6WoASKwv6VnmYD9Lc6jBn
	 +wlziAviunr8md2vKiNqqpOPIAqS5FLo5tHUIrrgTHB6K0LQoIXzVtcU43T/O6DWep8pG
	 d///gE911qIr99TJwKPmF0/pOPCdArmwlJAj6bRttkaexOOMeJiA45BO49wy632PLrrtD
	 0wniGGwZbdFZLQSiOzf3LRpXGHogAvMn+lBSQga6ceUz7VPHgD1W+gmhapH+LtPBGTE1Z
	 xwBECBIAX9UlWQ7f6gZ7u9ZhqWb/poj6b/YNAzuSmw4L2JOO+DiyahL/+0e+SqrtwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tTMisofFeOSGh8RspERi6trxjGZq/rFSJdG33v2y2cw=;
	b=jpfLKWWYMETqxjAkorH5HqqSqtV7JQndN/9pvB3FfkQC+qnFhYrYfB8T+T4yaq3FJYzM
	 Zz4AEPs8miKBRSgTN8W/j9Hpk3SJFvbTrjMP90pvvWuXoi2DXIJEvZySITfbtCc5/vuZz
	 4x9iCNDvbepzgUaiHK1CkClWAoY24xIw9Wh4M79C/hddEPXOXpld7MaNdpHQr6CJ8ODKM
	 7fNtSqFy3WiQYwUYuaHhTUT8p3TS7hZBybHp9tUCP4ZZbg35LS5yZBtoKPnjN8dTLnMz6
	 GTeujm1nQ9NYOaJHYzfyuiYVfC8NlI3qVvJxjgnORVDRxh/X5DiG7O7SD9FVRynZIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOvg0gFz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF99606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOvg0gFz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so662957eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796790430; x=1797395230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTMisofFeOSGh8RspERi6trxjGZq/rFSJdG33v2y2cw=;
        b=JOvg0gFzUb4vo/JKSs2kcReNlukGTXSDwF2I0OWIJIhH0xZxIMTTEeoWheSPJ0IBxI
         3+SxdiPuKhmTGt8rlV7g/gr0yOg6s0Zi5OJhGTQyhGZImnk3/2NIRuw9eUiLHCpXlUun
         8UWCayQmh34vSPMJBDqC7UH/ejmlQE4wm3kUMBwslsMiHiamW9CNQXy6Uh1Ek7PsqBkK
         cFcEg2pSBCQG7WIbFxX23slQDG2nxDVm+pDagpGKao+tiLOA7ggJofR13WzXySAu00Yx
         ZSfma/VVhHzgrMSbpBqzalTKESh3CEMDYcNMBPiXqLlDPCTuAr71ppiDd+XcW76WV0Tr
         P9qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790430; x=1797395230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tTMisofFeOSGh8RspERi6trxjGZq/rFSJdG33v2y2cw=;
        b=Qceh/fpWfWsUC/kGI9ty0P1hvIYXbhUszzATz48iSCNHldKnKlxK2OwOd7p8mYHnB5
         o9aDbieotcY01ZRVQZ43Nw+oYE2RcQtV6NIhcl0q7sdcB/0bZ4PnQx9e4AI7PlHnp3ZL
         D9otxSeNCUjmheH61SCH0k3jENUsHw9Q0PO114Ocv68AlPpneY6S3BD3r9iSQHmdsg+S
         rrSEHklcmRuJ+MJKTj2tuCxgbfHZZiJGA8D6GQ4Hgf78jNKDln7gegdX1QF5CkaXm67/
         qfPAwTbysDaGjzbPeKEEgLxinKHBflghiXbK0l9ZUK7KTfzTUOnlNIT5bi+rSar8jj18
         jsSw==
X-Forwarded-Encrypted: i=1; AL+hErFGDfrIk5fXDg3928TFNUlVoDqWcC4HOn1Sx/Mt9LO5feaU6Unnz/3mJ9QtINowX9d/3Bh1JmZ7zdjWmy8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+N4XzkWP/12dCkp1KprPWfq06o9rXobvZQROm0ED0EKzsSkpn5
	KAre4dncFog48sOe0pXUxvIOHBuKqgr4tXnnsjK9uJum7typ3RJDrt0s
X-Gm-Gg: AZFdTZf1dPsbwxa0vwZJHfJbZwKiPBOyeWuU/pwi9/Qv/Z7wFjT71h1F+2bInnFriwF
	q6knbCF9PYoxxjILgdwUdtHGFeJv/Ziy3ZeeJhqXA1jDG4Yf54Az7bHNkAUkD70D38+SZhNTtTF
	0c4GGE88n4rDgoSM+a665d81vvVQE6I/T5mXxkJtqdBEulY6yiqYsTAdPr5kYWyhGbOrHRH+UlA
	IN7LcbSq8pBUJxe7SzE6pnkp1Vg+yO/V55L600bEUjAyEvbxvXzLJdKy55PLogd98sogRwN7k3a
	QSL6JtEb+6a7j2xeX7L1wT2zEZLz89DDQgr11gyPBto5FR9+l3m9k69uLYRFXcg3Q424tEHEC5P
	5ZmEk7rGVb5PgsAY4oTNDIGUwSNN0ZFiYTNAb7BZ6JVk/661UYGESdRRHOIcM39MMb7cgLnSVYU
	w8aa+CPKiNn2xQZpmOz/8ERSMHTcbLWwc+JQDfUbwmTxN/rmW0MyJTo2pcETBx7uf4S2R4/uz7t
	KMfSX1o/JDfsj3/htJDStUCsRxATZnz0a8Es04spBgtofTw6OxF402hjt6AauQJ+Y7z/rBiSI4R
	WCpnIW/d2kUrWE34WvuyXHJK/4JA9mtpcsJDKNd7IOzXae+IzhVNqUd+ziwoF9ET4UCBQTo7vwz
	brTbCSwKq/IkE
X-Received: by 2002:a05:7022:b1cc:10b0:1b5:43f6:74ee with SMTP id a92af1059eb24-1b5fe760080mr991788c88.1.1796790429764;
        Tue, 08 Dec 2026 20:27:09 -0800 (PST)
Received: from ChanningdeMacBook-Pro (M027083068142.v4.enabler.ne.jp. [27.83.68.142])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm3751751c88.11.2026.12.08.20.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:27:09 -0800 (PST)
From: Chengyuan He <channing1ne@gmail.com>
To: kbusch@kernel.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	axboe@kernel.dk,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs
Date: Wed,  9 Dec 2026 13:26:58 +0900
Message-ID: <20261209042658.99544-1-channing1ne@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107014305.16442-1-channing1ne@gmail.com>
References: <20261107014305.16442-1-channing1ne@gmail.com>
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

Hi Keith,

Gentle ping on this one. As mentioned below, please use
channing1ne@gmail.com as the author. If it's easier, I can send a v2
with the author fixed and Christoph's Reviewed-by included.

Thanks,
Chengyuan
