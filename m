Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814536;
	b=pMWdGsBmnwiNmzR+jT0Ka4Ns18OnyHe5N+vy4Nu9El/KBmvZ7al8bl4Zxh2nOj2huExW
	 8Ctd1qrDy0RFjDPtEfGPMVqgoqjgax8P0rwbTJaIGXumB2uFSmKQ/GW0+cNM5sCacc5kA
	 UK/JaAHR0TknWahkieLuGrC/28X0B5/YgQsl9RUxKtGAbL9URqznKbTn7qvagp97Z0vlC
	 n+DbUdeU3ZBwkocIyqjcWKR/1PI/7lRQN+cbACkrAmuIMPJTA9c1/dQHoo+4lJDUcoC5j
	 JeV1elhy0u2zIObd2/pe+Z8DeMeq/qncvaJIGNc026krG2ody3a+f9rbYtoydcsbmEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
	b=eGBXVCJmrtgxCC+6LoLTPzxsWcf6JnKqOGF+L8WkdYzZ1LC9Afo7nqYk8Ns3w5mQFWF5
	 2sz3M58mjTYQ8WcobAkaSKaK08YL2dhDnBk4tBI5kOx9AdXcB44hB9dGg0mSx2xPcwlI2
	 M56fvlIPbmwSgWb0ZZ4wSkEBN/fmk2LYAw697ohKHcnXaZG+CpA4xwYzk/NFDLM6Z1EUE
	 zzGxne+kJwxGqXx05nohiNJErJZpHdC/nOpy5xAvwCVoGghACfsS6M2bcLvDdaGBCEHgf
	 +c/DgBXcMBAo/FUw2et0nDKzeHCf/ep0cIIy7fppK5CorRi9GOisvdSC9z+ZjL7Gwkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFM7x2WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064A8606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFM7x2WJ
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so263096b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:08:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814535; cv=none;
        d=google.com; s=arc-20260327;
        b=GumAVWT4VQrhxWncaMVI6kV502gRv9dj/39Zxhj33uhm4qEcpLUxgTWKZR021Ar/MN
         S+30mIopahN4FZneqRXdZgq12ZSNK2kFfKqLeq5tHqzAREE/RvM0gndKmA8GvwBj79fy
         chdzAZDd+ydr7tfqMtzLYM9+yDSZ69ls+0BBqyPngZv7cmpQ4ztQ3QAcJKuFwlCsv01N
         jfB/OcJ88vB/pwxPKthN04ZBH1prdr+LBumcyBI+dV35DMr24IpjSRpeejI6qcRVFErQ
         ELHm0iEBXJXY8z7AfevyjKazhLWBqUQWHw61YHa7IkYQPeNmk9ZmtarieUcMMmuSgKLz
         GaYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
        fh=NRbkfRyt40n32fMP3F/McQu+2HseK14UvsAqpTbLOfs=;
        b=NrJ3IdTF+p7l/0qOt3NsTadRtxsMMaLr/pKXe4/IuHS12W1FN64x+OShq63fkLrL7f
         +Q2aNAXD45FWgZf9xyxJZRZcX5GKQ+rSTle+AhEW3yByASOAcrsR+5gPJhpcyoMGgjK3
         zw3lFvWZFUk0ZGs6wkEm3VPtNHDFC0BybNpEeCez3n4nSmr6gqX7/fSpLVBVfKSQcqrY
         kmaGx8YSpXsg1ggSpdOvEA8csF2rl6NvPkgsTrBj52Kkp90MQnQjWXjVq+kRYWMejAQq
         Y1AWjmsbhxi1l/Xrf7I4UIXz3DQcrujUC8m0hczWb1jQg/w2RSp+aOXe6n/Bv22xEhdx
         vEOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814535; x=1797419335; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
        b=PFM7x2WJgqoyTrdWcvpMrQNyOzXvFYor+OIgIZJoBroQMsPuMd04bRS3iaPbg3lRr9
         UuRJTnWnSYH38H+bjj0A41v8kk8tLZYQJnJNjTtpMN/McVDpec8lR4o62Y4hMp7SVVO1
         m/4G/KKOfDQKkhEyqPkiyeKYBuTb415xzxy76xXk2YnZ6s1lNXvkfByZmXOdJodKBwAe
         rpbIbtZpaQRnCetQWc9zfBpGtdK81pn1TiR7bXnM5KYH7d/a/UN9k/lKsoUqxnUt1tqb
         uEvxtgxLxcJ/kYgr+rb4+5BWJjqxIXFlMIqFY7tS+UQddJd3uWiuZ2Odw3O+j0Vcsb31
         iNyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814535; x=1797419335;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
        b=gC6ago1i97ULJhJURGe4gZVCxltl9GeJ8ov4jLllxEKFnOz6QYa638KArc92FU22aV
         f3ohsVEcyUaOEMX2/FdSX/9XM4fLVXQCww7k2Yb+BKbdxYNwn5WniRwaBDR1wt5kUcMv
         Gjoids25kXpMqnmPi34VrXIExY8bX+PrFt/NQIH71GPFt1lq72YSkczdiwCfYntER3y7
         Kdo6jFdwxpIpjnKOufzOH2dvmH868dbDzvu4F7+On0MbUPxvQK6KJg44fbnWuV58tcYN
         ifj4d4bTJ2LwBMpQzo2dXOuxZMWrpDpjKkoi8cqX7r35tPUCBMBBXPzmEmS/lOLkMiIW
         V/cQ==
X-Forwarded-Encrypted: i=1; AL+hErHlEzflaGV6/MRRXpcWr6e+s7BwWCmc3B1s1b1/lC8WPXEQUL/RoR2rkD5dgSQNPV/QnGJhD3PrwNMrjVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z++XsHgHhIGo3VUDU8F3ruYW6VgnV2BT8hbi027kCFG+QkiLzrM
	oufkYYvF7Uc4v+shH5qSUmqbsJ8Pwda5q3IgaItEHrX/C993fThn8N3Qwo8KjKxaP2QN8RLkryD
	Bhp7cMSnvB+kD3UukqwQD/FWlD/MWmeM=
X-Gm-Gg: AZFdTZcqxKhHGaCEmgHyDp0qYBPcgfX6g6GFeHm0TTH2zeNjBry4bvKz7VZULkOPUah
	Vvwba/IosYvuXYWKpc9Hl4oEmZAGF6qskc+r4TxbLK6WEvjLBt8HIHwKENH4ykKsppDVMTh8s82
	DZrxgspVxCUK8AFFlXOQfoVuB3zDk0c4kV3fPW8xpRtbuwCBL+IJjLtb46g/z9Ko6mq8XTD1MQn
	v0ADztIuVGajIvqOZoXShA9MVZZfuTyN3z0QkLkCSslAhIgG05M9Kmzpzh3GnSlULKeHwlQEZ38
	tGvBgh5wXfS6vfJqJfdHCH979rLigtfnlUfJreR77yiuSdXJ+JnYBTRwAI3swtCyveeMAKtsXew
	ohKEJ6Gg3PVAim0q42RG891nQ5HfzQJpwv8MgLVn/Xyb6AT8MXrZEhrTwN2wbTRrdUXgCv1Jx6U
	5qKXYkS4qhGrEJwd370gCXhZ7M8v2B6W/HD6OK1hQbDc66aYicH8Mr+F1scUCt8uwRY5Kia8dws
	g==
X-Received: by 2002:a05:6808:301e:b0:57e:bf29:e30c with SMTP id
 5614622812f47-57f93ee7763mr1720829b6e.67.1796814534820; Wed, 09 Dec 2026
 03:08:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207224833.16631-1-dennylin0707@gmail.com> <20261208171349.86769-1-icb@fastmail.org>
In-Reply-To: <20261208171349.86769-1-icb@fastmail.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Wed, 9 Dec 2026 03:08:43 -0800
X-Gm-Features: Aa3M54r8scZsDx5nF71B_HXgzKJsjOi3LIOhJmCkdHh79JfDN1UtZZxDq8CJW7s
Message-ID: <CAGEkeHfdnZ1d22QJFH2gJrD3Do2EoEKMkLd8o-jDAKDx291VSQ@mail.gmail.com>
Subject: Re: [PATCH v5] ksmbd: refuse to open an append-only file for writing
 without O_APPEND
To: Ian Bridges <icb@fastmail.org>
Cc: linkinjeon@kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, hyc.lee@gmail.com, lsahlber@redhat.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 8, 2026 at 9:13 AM Ian Bridges <icb@fastmail.org> wrote:
> An open for FILE_EXECUTE |
> FILE_READ_ATTRIBUTES gets the same result today, with and without the
> patch.

That holds for the user in your example. I am not sure it holds for a
guest session, though.

1. Share a directory with "read only = no", "guest ok = yes",
   "force user = tester" and "vfs objects = acl_xattr", and set "map to
   guest = bad user". As tester, create a file, set the DACL
   "D:(A;;0x1200a6;;;AU)" and run chattr +a on it.
2. Log in with an unknown user name, so that the session is a guest.
3. Open the file for MAXIMUM_ALLOWED and READ it.

Without the patch the READ fails. Without the block it returns the
data. Should the block stay for that case?

Thanks,
Hungyu
