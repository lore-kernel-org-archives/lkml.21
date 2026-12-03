Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327424;
	b=nWbbj6gMLs8Z1CT+gL0Di1mVRZcDjHNsHuuAVpk6UO3EZHavj/RVJ6GdqE7NMKYAP+TL
	 qKkZb5zqn0G+okkpP0a9J/Z6lXXJkWgJ/akXeAZgzKB9gObZvHTPgs2ddPFyY73K8jCmW
	 f+M4oQnYLbocS3rekYyE4P15EYPG+FlnACwqirqal5gaA2VA9KbGS+sIdhp16tHmf8Dhk
	 KbU8IUDStDZaXE++0SMDA1OuiWswTHQJErOcnpwjSNI8QdZrUpcGoRpsDTzKM5zZ484cf
	 RwSUXSLSXMbi4W+WNlZ5KSaKtKjtNViVTRhzdAmcszAJrszCOCG4ifyBx/aJdxb3Ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327424;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=SOc/V947bqgPfUt+7TNkBZnano1Ny2EIvdcRrWgekSI=;
	b=0fugPwBeuDmUeuk0JphPAfWfVzp1ja4XEnEKlHcZSHnn4BDzUBwIWBmDw79TXlVNR+sL
	 6qeYTlSWIAMJZKdi0jDa3qxRDAj1PH61FxO/nFaFJNlCmiTntnYZOP/rj20KJZhHwZi83
	 ARf5TK/9TsN+LSWQoUP05jlZD7QUJlb3Nomb3dBNe1QDp4QbGVcMblKjo/kOSZHZjRieO
	 LWBcr7d1MQu63IPh9hE5idBaqLPXhoOJLjTR87yZZPmmWz0IDMJRWOrujEL8umHqlQHzj
	 W7LweEI8ZFjDJ6z9dnZipRF0WehMjuwnX5JcnRu4Vnz7MLIg8Yla7N+Iy3dvybGev3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A00606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71aefbef495so129402eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:50:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327423; x=1796932223;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SOc/V947bqgPfUt+7TNkBZnano1Ny2EIvdcRrWgekSI=;
        b=s7pz90r1LvqrepObg4XF+xCb8HqBFz5t8sshaU6hdQA+7Nt+HTZ6sTFyOCjQg+DGGq
         NQQsB//Vi4+FaM0wzhuqRF02VJ980pkT/Q6usqQjwC04Z7OswbZV3bTmYNlH6prVnfYT
         MZ7MbZarCzgevgydq8RzScp78pi2Ra/MTW3d1eassm3jOrGUJGKMkpICWDFVl8H92mJ0
         Fgbp2gtGhqAJvzFApTVKapDszKz1VsCFtisn2caWfjXFLN55rvLNU95FugxmZ8E9PWIE
         mofuQlaO+ih2hD7MyCogffWL36svz0mUb1Pkml408eBxfTKKo3zEp/2LL86Y415MB5zH
         qM3w==
X-Forwarded-Encrypted: i=1; AL+hErEsIfc75CDdcyI8IGzDZLHBm0dhuJ6aQv75YXJcWmz/LVMpGOaYBtprE+yt68SdDgKib7e5tlyetkLMsi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xBfv81WCGobdp/YmFuz6ngwIlw7iCWTjSFgvAskfq8BVmmQh+
	PTpEFdrN6zCPiAO73NMLR9CXvs4tGMh85YnfmxJB0mn37/OkPalwdnYYhxdmO6js5whGWMY85PL
	YemkNksWWcxEu4aSB1ifzX+PaPZ91AKYAoRN8om0e46q5xzg47R1PDB1DHAw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:a781:10b0:703:8835:5fd6 with SMTP id
 006d021491bc7-71b391e77d8mr28056498eaf.13.1796327423008; Thu, 03 Dec 2026
 11:50:23 -0800 (PST)
Date: Thu, 03 Dec 2026 11:50:22 -0800
In-Reply-To: <6a2c4b8f.be3f099c.2836ae.0001.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b11c7fe.af49525d.22c80d.01ba.GAE@google.com>
Subject: Re: [syzbot] WARNING in update_curr_idle
From: syzbot <syzbot+e671c2192fed8645642e@syzkaller.appspotmail.com>
To: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	linux-kernel@vger.kernel.org, mingo@redhat.com, peterz@infradead.org, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

This bug is marked as fixed by commit:
c095741713d1 sched/fair: Fix newidle vs core-sched

But I can't find it in the tested trees[1] for more than 90 days.
Is it a correct commit? Please update it by replying:

#syz fix: exact-commit-title

Until then the bug is still considered open and new crashes with
the same signature are ignored.

Kernel: Linux
Dashboard link: https://syzkaller.appspot.com/bug?extid=e671c2192fed8645642e

---
[1] I expect the commit to be present in:

1. for-kernelci branch of
git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git

2. master branch of
git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git

3. master branch of
git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git

4. main branch of
git://git.kernel.org/pub/scm/linux/kernel/git/davem/net-next.git

The full list of 11 trees can be found at
https://syzkaller.appspot.com/upstream/repos
