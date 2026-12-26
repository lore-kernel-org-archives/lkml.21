Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305885;
	b=AIBMscA7Dzi5/IHEsg0G+sV2pnOSa8yexSpJGL4p6VtaDCSh9CcAmbRM8lvBqlmwmOGu
	 u0/NVNh2hmfBdWUxbvU0QZLzwYANUCQimt2B76Qia+NG2QLaB//meVvX7w8bv2pECDErO
	 gfblFDF/mk2WdpRX9doFnq76wpB5X+5OZkjuWi20n4Upl+44p3CpuDOzwznWI+LCCeTXw
	 gHBqhmNs9HJ8ET9hv/+SkSDnvdRQ5x1b3erSaESUaCVROncWrO7mFWL2Yu4xp4X7sA9dd
	 IHZUHOklVE2ubWARx0kLa+lnSi1nUeEXdKcwDIZYMPkxs3vkWxWfZFh64Zdzpq+h4Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2GdOXhGzZlKDaMwcQgeiKAkrhSbK1fRLIYA8xw9UiaU=;
	b=bLBYg+DsPPBW5CnCZL6lTOsDkRZojA8HCXMC35AiikNiDo1AFkWKKjrf4n7JFjwBbOG4
	 +U3jfYrmYQ5vK4y3vdNf4qTJhnMhd2ghLTSzhw3xSWlB/ldTfeweOYjf1rZqjzueRe9Oy
	 rwvyM8psfBhQJzKczoNQ6J71X+QmlsJusncZhWnElMatsaN1QoN+XfHEZr7w86iqtFe80
	 pDdDBVelqbF++I5NixkBCJFunpyzKEYSeW4uB9b1zUCohHsx8WLRZXKfFj+84I/UU3AFz
	 0O6d7jfq8MUD5eNlEoWjdSdBkeruajEyfW1XET60wEV9sKpGAMYVhhjadnFlrh5Vrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNxZEKuM;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDAB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNxZEKuM
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso6860316eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305884; x=1798910684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2GdOXhGzZlKDaMwcQgeiKAkrhSbK1fRLIYA8xw9UiaU=;
        b=mNxZEKuM3xIpstCl0jlHlSFcMxcRU+qCQ38XhZ3dVNo7xHXiV6cDtY700aubzicB+a
         BTUOuxRSOXKiXS2HR1TFlGj2nEAJsMg+ceGP97Re37xTizQB8DN05p8m6ky0FeE2CmuU
         u84JDodQdCVtg0WewbRoqr4Rch9PyN6D6NmxvPu0nFaWNFsoq8ZqKzqUx+Azf1JJu5pL
         e6LlZaRofHaz3uIm47T9IkAFoBHhMnDpF9iYoVrriRzu0mJx5NvwO0WqQ1QMwYV0O6L5
         k8LUqi7tpJXBVLQuSpxZ6NAIX4+Qh8rgjRMrcnKHiMKX8bcWb8fewNOclry+OnUlN8xr
         zOXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305884; x=1798910684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2GdOXhGzZlKDaMwcQgeiKAkrhSbK1fRLIYA8xw9UiaU=;
        b=Fmb4Qvyv7GlbbEdrKe4r/jLj0xApVt77Y/fDN16V+mkMRyMxg3KThgy7n4D5F7j76X
         ag0P1uoZAlbxvtUs/X4lN9xQqBZWBu88e2njt9HRwmvTUkFjyApHPOEtzS4tLu5O2zev
         eUgcVMoAiWOjE1vhBoaVqeI2l5sRbTAhwCzv1u2Ha5ysnZhByib6YZWvj1eKOcaezh4/
         BpX39GT5cQuIUIgQ5EEBBd9okgmntZaA8P2znmLXmECm/0OfqtbBmB0h3J2rbntiHfib
         qh3kHI64r6uKEEabia5/yfRxrbhsq6rtO/c1cI8OoS2mn4d9c7HHq/ooeFnB9uHZlRFw
         J8TQ==
X-Forwarded-Encrypted: i=1; AL+hErEPi6hzofG9nPd9RrxBaWWPar8x5e4+qt2yXKTSH3Iu/4sSf3+BdS10rbtOYpP57sBtOqlp3cJGK3l7INA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/YZbL88T4CXGx4C7dDr15s0Sit3XCWlNuLE7KA3jWRkS3k1L0
	gBjukVGDpznU5fzod+huEATIitnDVJTDuJxw6ht0ZC6qBi55RxPnXBzX
X-Gm-Gg: AZFdTZciQduIQ9amlqBJp9alJP9kAijCbQKJF+xDg04+2l4CZPdRn0IYyOqvjqoKggs
	bTGLcckYqIxjG6ZxJkLOITWQpzjS/4na4zIOnJlmbxtxwHEyVNnUOL1D3bRhgj1uZHvHxbaaPr6
	Ms9lS0YdL7pUuw5/i3hww3us/+inhTi70hGSLWb1m/xUU3UulUD/M81UebBNVsL2tVhPzH7ZjKO
	J54D9t5aqomiwUkb6lIsS0oyUm1j3qu0K402Xf8s9l9lIksbhTgpJuADT163CWIttWUoVlo9zYm
	cethKwwN84s3igynx2OQH28ozvMI5a9ayIlecH13NfGp75LynBfjFTRNKIncRwEvyGji0p09hRc
	gXpXxl1sygv7wWnb1Gx7ogP38OsphxVW5lhdY9wMb1BTMO5FvKneNu8NK88snXdzKcDijsB63sK
	sBhrSEiSPBJxKKBvFYkT9yPTS9d7ACC0ojP2avlcaxlD74SvDKjiDMLQNDuRrRr2bypRlIsVL2l
	QFnu4t0y7/9vKI4/enMj0mHAAtpjDkDfpN6Vmuv07ijdpgxP+OaGxIBcVlVJEFSlpoGqTg5cNsu
	TYvQ5BGr6ll3mHA64C5KIsxMLOdHwpuV9Z8gMGKRkz4V8wPZRsw7q5BbrDPu9uB7pc02IwcUD1d
	LH2o1tufJ/C8SlUTjLKuIOFA19oUR7m0m6juuHERSDDy5iApNlQ==
X-Received: by 2002:a05:7300:4315:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38b1835871emr22274487eec.15.1798305884234;
        Sat, 26 Dec 2026 09:24:44 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm24572425eec.11.2026.12.26.09.24.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:24:43 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: sander.speetjens@gmail.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: raspberrypi: do not mark the file comment as kernel-doc
Date: Sat, 26 Dec 2026 22:54:22 +0530
Message-ID: <20261226172438.4817-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261104145844.32361-1-sinha.aryan03@gmail.com>
References: <20261104145844.32361-1-sinha.aryan03@gmail.com>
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

Hi Alexandre,

Gentle ping on this one. Sander, who wrote this driver, has already given the
Reviewed-by on 29th November, but I think the patch is not picked up yet.

It is still applying fine on next-20261221. Can you please take it if it
looks ok to you? Thanks and enjoy the weekend!

Thanks,
Aryan
