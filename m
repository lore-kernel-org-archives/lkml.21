Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=61.135.153.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451495;
	b=0fi7FXR8zxnByzRfQB3kDexD5Q7kHkf7dA3Bk+ILB4HsXTZB0rDh7/m+CBPVLQSz91NZ
	 UuI+ZV3JPIoRLKmsS58DTMsBMZ6oPOpfsCrdsMY7eo5n9j2acFbajeiWEwUst8X080xpL
	 P7wagwAKCuaq+uw1pUDfrmnxoBuWa7WdKHkNJ6ONcW0J2Bf6D+keIHnPiQrOsY7Uhv+c7
	 y+Q3ZUuXX/3RKR9RxucOdV66R6U5zyKKAf/RTKFyFlhphhaov7Awi8IzHik9I2PnevUuy
	 DUWCTZfwy0D2lu7Lz3JisHYqQs/c6TnNcUoJWzOme3kh76qKcAmqJYSe7g2uEjLN/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451495;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:References:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language;
	bh=NfVFSUYCQyYljJ9wDKgyBOunpo9/QoVgwX7IA5spvjk=;
	b=MeATkYqDyTL+p6eE1gA6qL5sdXjyjLJ4Mq/GNqID2T28mQMk0J6eXT7EeCMUbYsWQD/M
	 USGiDJusz0xYRUZk2dPSPQjZjQbGjJyo11/XlDVe+sLBSc2AMpjg4UX5qDiHl5voUvNlD
	 1AI/z79UPJ2XHwYT3s4IYje4UWSv4jCzbQ4zUxwQi8P4TPmLuEesh6g+rYLmHEs3D1uHk
	 Hn8+DzGHAGsqiVyS4gQgt4je1vY4r+Nfx0umNVoAyJ+fwY2x0X210EgLO5lWT9F9myF+f
	 1hJOFHFa/FE3ES/nZYMLgdY/jCxSZK4hvkBlfHrDmQUjxxoBMH3+/WKCABiF9swpAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=61.135.153.182
Received: from smtp153-182.sina.com.cn (smtp153-182.sina.com.cn [61.135.153.182])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA1606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO DESKTOPQJC4P40)([58.38.107.94])
	by sina.net (10.54.253.38) with ESMTP
	id 6B3231190000056C; Mon, 28 Dec 2026 17:51:21 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: BD4166C4F3BA49659719CF2885DEBDC8
X-SMAIL-UIID: BD4166C4F3BA49659719CF2885DEBDC8-20261228-175121
From: <zhangyi@everest-semi.com>
To: <alex092lap@gmail.com>,
	<broonie@kernel.org>
Cc: <lgirdwood@gmail.com>,
	<perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <03d601dd9678$8f217780$ad646680$@everest-semi.com> <20261228092820.3731118-1-alex092lap@gmail.com>
In-Reply-To: <20261228092820.3731118-1-alex092lap@gmail.com>
Subject: =?gb2312?B?u9i4tDogW1BBVENIIDEvM10gQVNvQzogY29kZWNzOiBFUzgzODk6IA==?=
	=?gb2312?B?a2VlcCB0aGUgcGluIHB1bGxzIG9uIHBvd2VyLWRvd24=?=
Date: Mon, 28 Dec 2026 17:51:22 +0800
Message-ID: <03df01dd96b0$ff868780$fe939680$@everest-semi.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQGGeqdsH25f4rWuVukktRRhuNwNrwHpbRn5uBEguuA=
Content-Language: zh-cn

Hi,

>OK, I'll drop patch 1 if your fix works here.
>
>It's odd though. Replaying the writes from es8389_remove() one by one
>with i2cset, the codec stays at 0x10 until the last one, 0xF2=0x00. Then
>it's at 0x12. Writing 0xF2=0x7F at 0x12 brings it back. There's no 0x7E
>write to ES8389_RESET in between.
>
>Only writing 0xF2=0x00 while the codec is running doesn't move it.
>
>Is ASDOUT also the address pin? That would explain it, if 0xF2 turns off
>the pull on it.

I checked with the designer, and you can change the ES8389_PULL_DOWN setting
to 0x10.
This won't cause any other issues.

ZhangYi


