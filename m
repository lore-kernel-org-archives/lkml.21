Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334878;
	b=vMoSlT5vmVc5RkpgUZVnSRhv1c62tJ2hQ68vG9X7ts6UHtX83YiAZ+rv1QcUtFGJphi/
	 bVeQUfRx+sWKxbU7GqpbjDFxgQwKUtNNTWBHtZmQXQzwRKESy3ZFvOSOBUsh69Efc49In
	 6ZOMpZcwSRG+rRy8vrkVfRAhIeGclFIkhUCXypecYsRynfs+1lRat/q0MD+5ahA1ioDyl
	 h5C6MSYb5r8C8K/wMtT7iV720T6ho1PGzXNCFJNfk74/zfFekdZ1kINk0LiuEf8nVeckW
	 kWxJ2hy2wo6kigh7EO0RmZAZqmt7gmXUjqPYKsMcLSquIiVmqI2x6s1y2AvHpKX526Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	b=FDkm6BdYSoZVoEz2M9DNeZ78ir8XTz09Aa61bg9iYXY+tzgolS9KS4gDJPiTTeowbGAW
	 g20KCzLSc+qDIkKcxjCfndM/FbZgzNZOp99dkwpkYVIg3kfGfTXeK5Pa2c+hjM4rfpeEE
	 uqd/OWunzAqK76/RQsYp/ge+A1H9TrZ0OBCBw9cBXuMy9+oMr/qFvGEb/+kdVeNEx8lHk
	 aJre5jlJqy9Ur+7e2ExqJTnAarD/zK7otyFeHPjs++IHd0DhtEFzoabLiUTMMzsLRrdPq
	 ti3s6wdKd9CGd8juaoIfJwCqwvzfvmdQyiwuVuTvc/Lv/R0KfQihWS0aUcBGHHcIz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4DF606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9271F00936
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334878;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dEgXURd7lhgsHpa8JGkGrFg4g5uVMREULDtqPuF9bd/zZJkJk406oO4ZozewOlnLi
	 BLCpDuLFia5f8OMZgn34lykyAxC/V3d8JJtNwk90hXqpo6213zJtIl2pKjFYGVlIF/
	 Dsd3Q7/wZw/yZACDzXeWVjEUXN+jrgVbsWAephbQMU8sdDW4hVc/9v7OoiYBnxVe13
	 rJZJ+BG9/0BdCLItIVRgc37Zyx/Z4lddsFeQ3UzMZsCo797XqWcgpx3YCdkWhcOHQI
	 2fCv9V7iQSu+YTeYG+TEIHqCs/Uy1si8spYDsiO0fkobAHeuoXbohEpjX6oJeOC7hX
	 unoGJ+Z9lAEbg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51373ae637so60191566b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:54:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGazX29NjPMSCW474bE1LYUaXYhcbb/yiVrbH50ta9HYHC2PkU8s3I12hz0m6KCLaDA45hMlWBMnYL130k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T/EnXAm/3YlL76XAHbLsfXyglWqH8aGJhSKvgi2VKYyADwqAP
	gW6VAKXqlYtCcjf16MyOM8eSrN0lq99U0cLgxUgNOcK+d+9bYj5Q0BcEpXPIshrMXdO+W77RfVv
	/TqpPceIdCmx8cZdT6i22qc4eLSGakNI=
X-Received: by 2002:a17:906:115a:b0:c1f:983f:d8a with SMTP id
 a640c23a62f3a-c513a89ec1emr2754941466b.24.1796334877048; Thu, 03 Dec 2026
 13:54:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127031053.3695758-1-zhanxusheng1024@gmail.com> <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
In-Reply-To: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 06:54:24 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Gm-Features: Aa3M54pWaABbIcru-CJsSIltA7dIu6-EanUuWTzQNj2Iftft0EyLPEuU_bO23-Y
Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
Subject: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci21b2d842c5457359@syzkaller.appspotmail.com>
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com, 
	syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

#syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
ntfs-next
