Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906372;
	b=W/1KLvoNil9blO2SKKIIllYPgjWorveuyPInmVIoiK/+3cfzp9FQdCLwRPmdu+fOloiE
	 PiE3LP+K5G4G/aKnIRG5eghf6Iqn8lqnDP/zfee7jCbQxOJNepT1fyrec9fVpsp8SXl4/
	 2pZzOVqhZTZ3ThwQWJNS5GPDDLKh5ByJKZeIFHJlcxWGdKKNfYeIadlk9mc5ktxk2lhGr
	 7ZfQ44nHMaTK9R+NitRi/DC8KH5V4KbMg8tpsZrBJqb3TQzY4pfhTx23OxBAZSk2fMtHt
	 aK3ofBajU425JYVMnre394n9TzY5yVqk2K/hXD+KgtkpUqysmCr+HzdTPH+PEealgVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=We2aeeGwvXF+eF1HMw9CJqVHeiVwOZrao11VSb2AC04=;
	b=pgJGuVUdYn3GAW3jHqeqJYnVUa4qucidMEG/n2gz1/fVpxQ4O/pFB7wFRhNa283mjLRH
	 sJ6y2aACS2oBCiN4cJyza3MruSXI083KqTyaQpvl7lolUednttwdN8dhSlq8a/qNAVk0y
	 MxUYt5fqRnXUJDI7EvrIUFELGoGksmg2YbLnII+fI7rXuoYz5dVhPEEMCHxICcabk1IFD
	 jaDt+ebO+tXFBepbhJj71dAU4SH/AUd1w0hyX5t58R0Ioc7rn1srzOUs3TuZRg1ndlbWS
	 AErDboLWFfKTw2dLegRc9hLrkRYTc/63kgt1deuQD9OjfuO/RDdpG9YWG1xdIX/E5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnWruxpe;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBB3606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBB3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnWruxpe
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a4f95370bso38011eec.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906371; x=1798511171; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=We2aeeGwvXF+eF1HMw9CJqVHeiVwOZrao11VSb2AC04=;
        b=fnWruxpe/uo8ZWDCbvbuxV0lTQSg68YD6UV7/XnqESDIw1v3L1VU7amwCSFnBFLs0X
         QS8CY5AsOu5537UPLXsdx1p5FYBXnuz7Hsxi5UncCfuyeV7llQK5dJDO4zR8SnrXKQwq
         g5XRyt2ObzVArp2B3Fozztv0Wy0M63j/tZ8uo/iX/P7Jf2UJPQ1nGF4io7iQJcTpzat3
         5KH+m0+9dGTswOSgkM21lO4IiGrBupspPhRwHpieIPqrijOZef/NHQF+wRXLgPUyzsPy
         HJhv7N7jAyIeFXQAJn7tJYHTfbG79QxJMXPWhLzRZsPNDpv0Aqu0fjF3Xq93wRZ30nRY
         q1Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906371; x=1798511171;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=We2aeeGwvXF+eF1HMw9CJqVHeiVwOZrao11VSb2AC04=;
        b=geH8GBir8BWLk2ekmcdzsumcZQAsqmXVfw0y0I6PcnO1kGW3TRbnBwha7ebM6bl8pK
         zpTPTnisj6n6WS5Gw7OSjlLmpu7GduaQIw/pmaMArcgFRt6cueLnECk3gHU8ojRTSAj1
         Eo0v0uTEvZBT0Ln00Qoh6unT69jKakMVx5A0rUgLUUHIecysI/aD3ZWxNzNJtxp/1gsB
         exn1wO7aLDHH3LVy/VybUjff6Z8QH4iUF7Xi2f+8TsJyp31B7wvkU/v2NeYpLBp8WLwh
         /qgfpSi3CKVq0xCj3+5hoXfj5UuXzAxz63aIN12c+FrffYfaQcxCIhWy8sXM3MFpXIv8
         OhdA==
X-Forwarded-Encrypted: i=1; AL+hErFmerlt1ImrES39BntXWvrEBZNDrA11I6M/1l44u9284YWMsTr89A7KqM9D2BROq3ayYjOLRH+7Qg69d3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiTLW29eGuByvD/7MQVAKyKv3uNBRqFOErb/90yD1Qkw2TUCF5
	aytxHvB6m78jTBnML7KMHjNI8jG9PLP482gnOCE3b20Fdx0QVuncraK9
X-Gm-Gg: AZFdTZdHeNg8srJOqrQKDQglpCf37Jvt+p2hUk+n+NFTu0ZBeJLSqVHzl3iOYx89uOA
	pkB/VmtfFj5UjoHfRRpBCIay7OaQdJPY56zmphaQF+l4O2O5MIiQH5Wruxzt11mvBrSUhsGZ4Pf
	tLr0KbDwqsX3hdF5MGTbPvfqwFwL8au30mdb/RBmsAJE6tYqiSb/uHVR68Yk4eEPHwnvvF3Tq/D
	zdFAWcoowmv5xsgJk6r0SjP7aRGIJBZmKgakoqZy63upbDJHXlPTVbTfz2T8LYS/+S5/xU8Q8kT
	oqffobmlRStutAg9BdPzo5EnhU0RuY02AkZmvzFR8JD8GaOUSwqGKAkGsWIZHgu6J8PuAXbJHCG
	+hajbh6RG0LEyT/0IgVGKn8S4jzWkaILQtZ1SQKUE0P/aLD4y2N+pga4JHG8oP1jr+gi849DPY+
	yy1/LQE14FtC9YP9ZQjeOSb2Uvxy5UOLBuS9ACWoygf4wuCvubXi/nSX38v9xfDI9z7DW1P5D5I
	/+ieCfJ0iI7/XV2u6lgFYoQ0QdlMXiT0GrgdHNZamDk/qpakfSBIlb/EFSbXJPgiNaUGxPC+YEf
	bbZYrWVyR+oWDBakfherxhJWqZERdKo=
X-Received: by 2002:a05:7301:7309:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38b14299863mr856110eec.0.1797906371320;
        Mon, 21 Dec 2026 18:26:11 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:26:11 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix pointer wraparound in CQ and TS
 offset validation
Date: Tue, 22 Dec 2026 10:26:09 +0800
Message-ID: <179790636982.778303.16046698881374453185@gmail.com>
In-Reply-To: <20261211154449.3721432-1-wirsbf@gmail.com>
References: <20261211154449.3721432-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Konstantin, Koby, Oded,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
