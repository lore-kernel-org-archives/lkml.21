Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659614;
	b=ZoO+rzzizxWczT1GxDNpW4lmnA1eNG9KElWsFx4Vhadp9xnufqOPdgrgVDxVoCDhSHRm
	 oRqrZV7kiEeXpgN1o7ttaL354YX/R4rPou9nHy4p7nSpHj8jFXIXu+tj6282V8gmy8WyJ
	 GCnFEvwEX80FG/t9eXCWElxX8dyqFuPmCe1iG/Zsngody4HaapuD5wthZDqxUgB0MTXib
	 7juJbH/ycAgjg5rTraxMZPRxAiDr1cydsYisFW8WAtuVBWpxVcJBl52QywPLTBY7NIKaA
	 VDSWyS65ri7LyQOZu5nCmJJJsaWlAWjjY++sAY+Hg1m+jWTlPeDB3qep6uo84pRvvdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
	b=olil7jG1QTYLx48XCLllLjQPE2sUc64470CdXAIaKiYUxD+fBzaO+ivfKti9XPi0lDkk
	 iv/2eLPO/BdUUJHsZaQsKDhPukLuRHy2pyBoXDJLciIY5FaWaDkEqtzGJxVmDXVBsifji
	 Tass7f0SB4j8znxfsgQmdQzB/jSw6qKzjLwheDF5d/GfuBmsES7boRFPM0r9spet5qjRG
	 7uSOHvLgbt4AT00/VLyUN+1fmhbIPS1fAIWcPeX+cfnrUoiF9MUskFdbXUYJYOW5yUkh7
	 WlZWU3Fu48KytB1Qn7WRP8tgDMs19rlNS4S9MaWUPwm4G/Q4XtXVgvpFeE8bmFYLazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lHashT/t";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285E4606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHashT/t
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dff56e9033so1008135b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659613; x=1797264413; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
        b=lHashT/tZVI7/bt0OKuiktM6xVYn7f2nYVQdewzyNjfc8YZ9wUXe4eVX0tDrZ5kvFr
         wxI4AMa8rkZPVBP15zFtGLc8UsdXs2XXii4iQdfiUlcvWOUZj1/gwYbsn7s9UrdMlucM
         L08nLasNziIqZ2ILa+Os6Nd2GHLsXAliZKshr6vQftUu2ZEu5PQ1TaByLg/gh+s3kr8w
         O1DfG165NfPfHSv+CGFFpbQKTd9UB2oy9cy53VUGEC0sOjHx4goZJBgUa0fCLJaaO0Sc
         XxWqZBf+YG1vmNHchqrb50vwo6WQ7T1ImU6oibBYmKCfILthHV6ssX4XkspoAwu2/yTY
         kG2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659613; x=1797264413;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
        b=WGN1qSkXdUj/GDZ90VdTKWIHMQJ2Cei9Y24mRX15C/b9pYtQK263A1Ba/Olq7v/VxV
         9vRrXlQ6dCFiJcnGfPn4V7+EhyDl5aJhbEM2DkbgOWpSzRGv2QKTRfM9PyeQQUn3jNe7
         +lIXBhmBYmV+8Z9UCW8uiGq9XsI70UJDDRt+6aZdjNci5GLy2rT8ELp6AP70WvpTcq5p
         B5c2ONTvHh588ldB468qZi5XlyHBs8EMGupH1Nh7omw75UCvEjsS7K/k55t0RFZHZ0bH
         QHVExqAFQ4e7ypNuLb2FHvG6Qn91eQwrdKbQzeJc5p/0BpP9E8pFCU03qrCj4HxeTKpL
         Aepw==
X-Forwarded-Encrypted: i=1; AL+hErEePAUa9ADQAjN+LICNrknu8Q9exampR4IubdVWjimcWQLRose9gffA5YezOI7pEqXXXDuUrQDZcMG87sM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VzKYFEBFrT3KcoBgeXzzQXTWQoR63QRVcNCEJ7kXIsbYQinAb
	eRUJQ8DDi9DJksGd4XM/K6E2zbqzlxzyHhpYDXoOlPgkjaSfVuKxbwbp
X-Gm-Gg: AZFdTZdX52HdAhU4ornrHefha9Y36YRkS5gKiVLSr+NGpo9eqK5mHdPuN+qr1ngZM2V
	qbzqeLIRclSIq9X19jlsjY9kZAlhYsYG7AI7Cq6tTgJkRIFQC6odhCZ3VyFl04tARa7q8gADXem
	NIqoIc3x9GH9JK9693UGxFfEbzFdEvtA8mmJEsntFkU+2AoRD2catPlVmZ1X9DExSsdBJRW/6Rs
	VGIl9uP7Pk4XFeKuZAqDNC8dN9XHQuKN1ehx5tFdqjuRSdubtxJnChTSWCeUxOt8rfZow6qFWPr
	2nbxQEl8qKcV0j6bzcRQjjVbL8VAPpnYrkbMM7CGiHKxcVdRtAbAZNt5B5H9O0HYURrBVxkaGml
	EBwH4iPGGcg6h/kPpuqbst6p2NUAGp8KvubV98LyPMnfc0kceXk+tzRxHzLI4wPa3if1BOLF08E
	Zh0E9hTvf6IngNu7cz0ujdwC5w/2DHoc/d6eECnQLA2OwxfAejw093tsG56Pmuz0H+jFcmTtvZD
	1G4gLe4FGlDMS8fwxq2WwKMUirXhhv5mDpFsrFOcb9GiTQDjINJ3AfO4Yac8zJQIQ890bElOMuh
	uMjGIzvsodj4ZzPxzCYf5jDcVC/niHrt/dPidIMt
X-Received: by 2002:a05:6a00:3d42:b0:8e0:d02a:bba6 with SMTP id d2e1a72fcca58-8e0d02abf8amr4706794b3a.41.1796659612667;
        Mon, 07 Dec 2026 08:06:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm2750176b3a.47.2026.12.07.08.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:52 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, alice.michael@intel.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
Date: Mon, 07 Dec 2026 16:06:47 +0000
Message-ID: <179665960713.1196348.3940485650575641005@gmail.com>
In-Reply-To: <179665804477.1184304.5098156870738807181@gmail.com>
References: <179665804477.1184304.5098156870738807181@gmail.com>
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

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  ice_get_media_type() has no case for the ICE_PHY_TYPE_HIGH_200G_*
  types, so they fall through to ICE_MEDIA_UNKNOWN.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only. The media type chosen
  for each 200G PHY type follows the matching 100G type, so please
  check that it is right for E830.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on E830 hardware.

Also adding Alice Michael, the author of the commit in the Fixes tag.

Thanks,
Alex
