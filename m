Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288276;
	b=SiwGMiYQsqXGtb7g12iPQgt2P3fE05vxLZDZlo8qIQf0IjiVX6R1tLQGeiTqLwxmvVt7
	 6VnphVZUuyQ4dS4P78GGqCtjC8aCmibzjiBNPuT8ktIjEMyYjl7UPmxP54/TV7P0JlMoX
	 +wGAG67e6vcpeBWl1Hdo7CyqzDPiLBpBZUXvcJQ1Ab/weR1xeyWs05BEWhwX1k/qNB+Se
	 Bz9k2e4ayIQMEpa5hXX6rFBsaY7QmNWN+y/MmU4WTAyPVJTuf3eeD6N/JD4W9x9A7HDsr
	 QhYm1keMbLcqozBapgCKvYVxfXha7Nhmkx03XyhkbEGMXULYHGqnReqhYyLwrnCcCBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xowFsz7a7yHw5ii7TkeNEgJ3AhvIR1YVOkrjHgWdcCQ=;
	b=N1oClQdwLSM1qdXJBaYb7caxUBcIlC029/oyXkY8rF1Uj+7UUx1fKHTHF3MewmcShULr
	 67nogHoedSaSo0keooFTwApv6kaLH0nPy2iepnhc5z06uz7mM8nHz8Xz9qKG+GEVxlcmB
	 ZoCZ5aFpf6z25lxJ63PK45huGZ2Km5bCCbSmWhAR8DTPg9fNE5OoXRAkqHCDpgUhGuJcT
	 u6CQLcVb/mZOkHjdTlX4roudNy8j85olFyeXXF8PdOaZLrYQ0bVAiwlWJoxbvypWcf39z
	 hBl8gFXwKwxQxIf2btx0bRAy97AvEMWYcBbdCl4UpYDU58MAycN1v5C8XFZDMjhrUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npnZ891w;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D2A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npnZ891w
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56030093250so656831cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288275; x=1797893075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xowFsz7a7yHw5ii7TkeNEgJ3AhvIR1YVOkrjHgWdcCQ=;
        b=npnZ891wMvGaW3EL65ggYx5xqQSvb8L8KZG54gVjwz6AeOEmrETF/oMr2LCfyMZ/Bd
         9JWj2wkdTPfWkt3oSwWP30ppSDCqmU0O99Z5kUzt4tkCOAAFvUYZQtOfRKeowBG6uoKA
         uBb3lwHYd2RuKOtAjRJ8V1mQYog7mKt2LCoZGr3yFSZLT2WFIVotC7aYUtATabGM/Odz
         heveu8kxsqwqQdXH+VQf6/lCERkaGllkUVlmwHDOXEli+GZ6Crf1PMdnabkGVYN0XRPx
         sd8MLE3MZTgrTA4FYCfRWVj0geDQsDAvFL3QHwvADp70v1jisIC68zNuhxxqiUwUesYO
         ZuUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288275; x=1797893075;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xowFsz7a7yHw5ii7TkeNEgJ3AhvIR1YVOkrjHgWdcCQ=;
        b=OtZZgUK6dEBX+LYLTWk+6VKfIiTjLAszINXbTFHcNYEvISxcmeVEFRWgvCVPTK6rtG
         eQtVAgd0gvTULkuhNfUzfZ9pu9FRwBfX6qV1yh9p6xAAu1LWRcDUzidlNbZDcko/IuZ2
         frziDp7YNFe6mhcLrfg/AgrlJuWw9o8+3fHYOibFPR2aCE4BTWOAjoQfo1SrDdBlLM3A
         d5b3zfBqXvraCNFxyE/IdEtr4CFiu16cYRDukJQ4wtgft7UCje7PjFtmTHciPnjwXXXi
         c9FGphA3wnzC6BqyD94l5mflsSgigDFhWDsR72JPunYXElDQvWUWeil8txhHGrJrD6R3
         Js2A==
X-Gm-Message-State: APuU4Z86maXEMfAbygwx340jOxEfU8j69tiZxlkc7RWWVc2QN/pTMN7y
	0GTy02ZumRp7cAzemUwTMFRKmUusuP9PUCtA8v49/M9T5lt80hNu4HHfq5vDXgjyArk=
X-Gm-Gg: AZFdTZfWeRa/f7UwQ0xDyVKbTSd2Uh6cNnOfE5ZaidQ1QTWjWDxs0xxQ2Z9Ah81XbIe
	SomhT8UEV8+ZM36GpMHA88qqQXa24P6JP8jBhDEV3GqGH8WCJJUFM3SYlLjS1xxnJ97dfs6OoVg
	tERA3joskZxXSlaMNr9PvBMKhpBlKKaf9+VMKGtL45vwGv469u1EXLq48xspLm7TYQBnNdLfEHf
	mkJircqfZUeQTLSd51n27wX3etp5iUyPjRq5GLuFZXmb0HCwY/2tIbJE02lmHpzuNn146h0uMmy
	YIpixRU90Up1pAYCKo7fZJWMRUPWPNATrvRPc4MW4qNmG6npUxjytFNDlXMbgwuidZG9s2CNY/X
	7HJYhSEI14rVtWFKKuCkx6LyXAl+CDyWyQun4he7p9t9QXZ6FD85aK76TeJVn8PVlrPNNimXojI
	k8+pfLqzCZBaVRoEMHpmjT05E3ZODzhrNN7WoBbX1dOrOMGZqnhSR1oILBkqiBfxfqPtvh671HW
	2d8gRfHjtSIIwskbiIRQCW5M5NwWI95UKfyFsjFFuKq3Ivw1zQv8QzI6H112y05s9iJy1yawqI1
	sZd8aYbepJRobK0jRmDD4aZ1x4BGrq37rTQ=
X-Received: by 2002:a05:622a:4c05:b0:560:27de:3127 with SMTP id d75a77b69052e-5602fe01c81mr9867161cf.48.1797288274815;
        Mon, 14 Dec 2026 14:44:34 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-56030f5750bsm956101cf.4.2026.12.14.14.44.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:44:34 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] fs/ntfs3: fix mmap i_valid and holes in page_mkwrite
Date: Mon, 14 Dec 2026 16:05:45 -0500
Message-ID: <20261214210545.49f5bc3674d44cd1@gmail.com>
In-Reply-To: <20261212220135.fadc1909921cf95e@gmail.com>
References: <20261212220135.fadc1909921cf95e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1 has a bug of its own that can lose data, so it shouldn't be applied
as is. Without v1, both original bugs remain.

In patch 1/2, ntfs_page_mkwrite() calls ntfs_extend_initialized_size()
without holding inode_lock. On error, it can roll ni->i_valid back
past a concurrent write(). The written data is then lost after remount.

On linux-ntfs3 6ad211033e3e with Mostafa Amin's v2, I saw data loss
in 25 of 32 kill tests with this series and 0 of 32 without it.

The original bugs: munmap() after growing a mapped file can expose
stale disk blocks, and writes through a mapping made writable with
mprotect() can be lost.

I don't have a small v2. Taking inode_lock in page_mkwrite() risks
reversing the lock order with mmap_lock. When I tried a trylock
instead, an O_DIRECT read hung.

I'm happy to share a minimal reproducer privately with maintainers.

Peter
