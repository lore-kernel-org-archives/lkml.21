Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882953;
	b=GZFHZTqcDR1M+QPFAkCOnqC1dAsEmOwJG7wJ3YLyrkqolC4KFXRZzaJOcvplX6VvNRVY
	 XI9u72pmGh7igUlfww7sn0n3y+IwdSqQvnFc0qxVkuPx9DeFyC3tJjcvF1SCL6T3B5WcW
	 JUaq9E4DT/3MbFXmTbWJvdVkAHiXoxXwezYRsvbM40/Gm1tTURpgnS+L674ddngH2Fd7S
	 1S73lTV6AZ5d/fiB5Phv9urnZ80upcsyqGu5G2079TUaWlfx7E1CsXPgQCxe/0apsQCrm
	 hb2Cr9/mNNOtmxbWmgXNXDayD0kx3xy5f1gmeITnV+wtFjl6ES0DB1R71aOjrRCqzCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFeaCqmg7FMdBjrf3I7Ym7emz+tVyvLZ+RB/eDpNaDE=;
	b=qOSiin3n9MGOKBQEymy0TwS+FG+TasAZ/7o/AKS5+TEgqi1G7EqSAI5dx8iWlFcQDre9
	 27sUEcKJk8I04DyU/Z36+9aHWt1dgfL8+2Q8bCvL6CSrJuwuxPWBbfh8fMas3S5XOBrNs
	 wG30i3DBVVZ2vIkGt0BkTsDXrYOq2wKSoTwnIUlOOhZDHxIGvIHVOyqFUoNhUaoCKxFy2
	 1m2SdrDEdlx2+7bFXvR3qUavbLkOhuYY4LWyFUO+kU6BpBrlwilYS36RGYkTfFslH7ZBF
	 JVn8a2KYqz5yu4kmlxEl5D03RsQzkG7rEGrDow1+GJkwvCyjRYH5kWqErYUQwTQkZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvremMly;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626DA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvremMly
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1154928a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882953; x=1797487753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFeaCqmg7FMdBjrf3I7Ym7emz+tVyvLZ+RB/eDpNaDE=;
        b=cvremMly/tjue7TDPl2VyvsgCmL6Fqkq7jQRmxMLz17NZJUJfrK7qqTLbV6mSgz5x4
         pd+RE1mTZu7eajmcDt3T5YSnZ1yoxXaOqzg83IpcpiGEd0nV6Ihs5w1iAdR2kr8ko3Ah
         9+xyvctmUuhzJ6n6p9iKfn1CshDEQZLCVMiTQpCWVJkTP07FM1EMeJg0vaQK24YT/DvL
         9KLoOw688RQzWamSuP/nLEs57ypk3UtP4AryCw6L8nX5fP/nhm2nSY+K0FGklZXD5Dvk
         80L73eYU7/U5EQQWY9+FM8XrOlaYPoR55NAnIuRN+HsP5LUE+ljgv0jEkMbfL5GvoUKT
         xWhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882953; x=1797487753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFeaCqmg7FMdBjrf3I7Ym7emz+tVyvLZ+RB/eDpNaDE=;
        b=RVYRKboufMGnZYGtmJqrAb/Pzd2Mf6LLL7aKom8FGIx6wDjpkU1emPYYkNTfNvqjvV
         7EIAICIaPZS282y8Kp/Vo5ynaUWIY+YWff4Jpq0t2+CCur5ZqUWKDJtYKgK00kZ+/NT7
         8LgaPG1EeEa672ERNl4x8NyUOQkup4PBsBIU5PS0aX5uUwGg9yUEQY4OuTjEhi7ELZf6
         apBfjcMnFv7lXt4GoBte+TJE0rn8X4ZywqaiKSzll3XP/T/R8LcIdH8LuF8LOfk/Jhic
         /qAS0Yr2oLYlerL8VQXBcg9Mga9P7fxHa8hRO8bF9fup5xlUoslW5HSzBE4/JHc70aOv
         d7VA==
X-Forwarded-Encrypted: i=1; AL+hErEYQ/qS7XrUNYtVp2ow5ktum3Yck5IHacyY4bARroeiVMSv+x2vw0x6CzYm+KB4SJ2LEJHCgDYBRl4Aj/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ3Sfsf6LZ/nEt1zVtOgPjmFl34CTN06K4tODcKWkx6GBlkYN7
	We4XVql1h46KnwrXwj4Pn1rU/zqnDiOKZm8v/eWq/kgExdm2sD3mP+zp
X-Gm-Gg: AZFdTZevjHgvr3Y6rb/ECbhETaoK6H0ZSRm1ZWNK/qaR1jCyR11iPcKqq7ZZVqyQCUK
	gMHbJKv2sFka0hFJL2K7ohH0Uslg/IZBwBbPUMvEulMzGAyjA0z+erHdHOrI1634CW0pjosRQfb
	oiKXplJiPMt8IU01ocz9AsAODWj84fUtoBnw/UIT+bgKIWtNpq6WB2M8YanYVK5ppC2SQPURzs2
	+4vzTtcbmgup3M1eEFVl8EW9lcR9tGJM2m4xHLPo7Xk6PlgZSp+oKmfuNDo9UCtQXu79nFTZa1n
	FSTgztmzmURiXCZw8z6aAWskWrCVm5wdmhSW8ZNh6++CkLE0wYQzMsxJ+tR5sz877PRItHYNZer
	aSpXaQVmzNEP1vdMS7C0Plse/67cWBB/IxCIXh5HkIqZPVC17TmoCplJytJiOJP9AiNgH1xPKl/
	akFivjIs7pZ6QbgobqEhuvGdccZR3vkvSKMCpUNScy/HAaD0nEOMCxnwj4qcm4gKqhrfWXB79YG
	A0DJVn3fmWcn7AsfhfQliynSJBuXfH/CHrnUTbgtVFWPSzrs0Zce9nrlLAAwxSPK1KeOXqx47kV
	7ImPrd/JFeVTHV99zQz+GbJXIafRbUblyA==
X-Received: by 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr5174053a91.57.1796882952705;
        Wed, 09 Dec 2026 22:09:12 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm3101599b3a.51.2026.12.09.22.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:12 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>,
	mark.rutland@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: boot: handle all compressed image formats on install
Date: Thu, 10 Dec 2026 14:09:08 +0800
Message-Id: <20261210060908.4190088-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
References: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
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

Hi Catalin, Will,

Gentle ping on this patch. It would be good to know if there is
anything else you would like changed.

Thanks,
Ping
