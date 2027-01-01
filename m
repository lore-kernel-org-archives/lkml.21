Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798824564;
	b=ekL2UzztcGi6ofSyIl5tyKOMny/yxvOqxaPt6G2K2o9nW4ZPDOsMzMeTem71X+ew+4UT
	 aaSzmwSu5Rl3hdkVmOlMmJY0+lZHoijcgMydh1XmmaxyMDuRpjTX4niN5ZGyIjvFBLMOX
	 OF9SAVBRGBqjhL34RYoylmVAbnQkr94/CJDoFdssW+w5IhyFh8kvK64mmCxNXLY/AwG1w
	 SAUbt0FQ4dsqPHZaZHRXNBObvQcpDn9QDuwbjQKhokk3BQZ/XIOTFlZj+jfrk7SpHpG7e
	 U7uwIg4L7TqlX8phFfAkFdufDlfBZXP6fZmA88i9fMtqZBlkSb7ut+t5fC2bZLfzRwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
	b=ftAd7mXrw103I6cLfAcHM8BpMTxBttk4pCk2+8kZuZtAhVSToib4F4dLkfnnkUQwv1vT
	 Ye9+aWyd9NNqc33VdGrgrWb/fcmHuT737MoWBgqOfsNgQDBPlHBPnwB2F57EN775QyPz7
	 VcDxaaaJxFq8M6hTNlHANpx7nSv/hwgfWeoPsRMb/iaiheHOo1ImuQKFCLU6uMsWa87Qt
	 YfF7TVQ3SobgieFnpPdElBRCG5jwdz3cBoZJ3oGyugMCSDLSYb5cbjMXCqxsqDSgbCKUE
	 S6cqZNTd7GkSeoxdO2InuwjXYCv7G23HWyZ8QJ0YYnxubbvvi4lVZvg1JFafBOQSAag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H1PWeXZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26A9606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26A9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H1PWeXZM
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so67473161fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:29:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798824562; cv=none;
        d=google.com; s=arc-20260327;
        b=EsvR4jQqZLLi/TWzYCexJ0zSYnmul4Dqf7b6ubKZnC6pJXzxeKpIFsLTyWqT0YRmWy
         QfXYhqlysp96EZdN9bRR4JEkIlyBb6QAxGT7Wh9ZkD9eMzLEWa8p0HKXkYZZUIJDePqT
         T6QITawMLxpsE5DmdKQVCRLWUuZvsTRb0aJAnQRaQ/Cx5lJEjTpnb8YejoY+NZtFPhUY
         wpaw9WJCH4xJZt3ZSmyqfggicegyXz9vvpOTxJ3D6GfbaqaaobD99zWJaFv+ctfJMXAt
         EIth5aJdv45ty1312ajUveeWYKz6cpa4B+e16y3rIOQfnpGEm/IvzFPSngR6/85/f8x/
         vkFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        fh=ThphrvkJUKwoZ+18z2DRXnZtw0tokJR1RBK0paKUyAo=;
        b=V+aCpWG1y/DfNvoB0bXIft2yLMZP03mErwyoJp/qwe3JKEM07SxbzDydMlYGhkeW+p
         44iWQ2UXKoEX7bm+gMhgI4WxdOzswi/k3yhga1pEA2nX1IfC9YDhjvfoPAEKZjXUSKJ5
         /5olATAdZIhJ8fArJBWBNkZHBxYfdPCiivfPA1ni044YHRyaZsS+RtqPGrob9NOlrjSS
         pCe0T3IYSTi6UY6msb/tKFHAVOfkuJoQkRSdllMSIXk7mv2tEBDY7VzgHWVI/xOvBobj
         91d1RVLR6v3znoLfmWGjJHl+FdHw5tZLOkn3Z1uxWXqt9DKvpOuSH+dATmrcGqY4EDHg
         AKRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798824562; x=1799429362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        b=H1PWeXZMsGZ2B2DRAykHOcWJDqN+CS0b0QIdO6CZj6ZDz/IuXlGTazqMD1rNlUsuqP
         jDDjfKAghghBcT/7KyF2IrtS9IN42B/ph3xtLfmNaXSmpyvN7Kw1Jmsu239I1mmwcy/v
         92L0BnwhYBUlkXdePVwbKIDSc7A+DJvxg9kYlKUpzabprRqvcxjcSJMI6KqfuoJmlHy+
         Z6RbHbkV2wMJYaRhePGc0XCzfzb0dxS/tZjsYGzjeU0k3/nIotgtpKx6OEL+MJQdnQ3/
         cSwegg2xMxD3MArResa7W6jPUr06TsD4MvXZQ/3+7x7oXt4g6es9CkhGwwg8GhRjj1g+
         S84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824562; x=1799429362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        b=b92QFOuXAvpxvfW0xmRF0hnruM3C0pSEfxYm1X0gViaiTfbAwxOOtYOmEP4Z6Uz8u+
         uWCWZj53I1StZA+Yrri/5UCNAzU20ok985aDOz/T3+QlyY5QAwaYQQjPig85n5ijV4dV
         Vu18Kuk+oLz29JIwnqJ+GE3oXfYPiSzOvuq2ZfoSl0+fJyNr5NMYA+B/ePEJsfz8puk3
         tN+C0NKUZDT4tdKC7CADD5egipbpx1XXS/0zLLJFAHBb6aSQRrT4kEkX+UxLubNimRy5
         +wHSvgdWqYfN34NwQJfeUDo6/mFo1ixf+dy6fVlPTcdVlf0Zzy/VuCHQiS1WJkmIhJqC
         ZZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErFLZyOwfJgB6XTI4WGTW4h004tIDtqTUoBqIRxmnrmlcHhPIvstfI9u1KGpI2vpia1YPsF4fHmO4Aa5uVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFdFhzl+7hzc5zAqRM6HAdXLGQim7gkubGtmLJDRXX4iLYIgL6
	90n8Jg+JYHc780dJECSIX5EGI/lABoe2/toGcLMhk61BgNzU4ARfLcsNsDaWJGCczuY7MbFlo7n
	lr2e7K1XXNb9XQWxdY87D8uMO/u3GNZuTi6Y7dBfz
X-Gm-Gg: AZFdTZflXyv3tBbWhI+6otRI72+2Jr4j5jyyBZoFJAKlZtBuushUG4B1P/tryErI+P2
	H7w7pl2mn6/3r4LXcsCJsoZ7uBhz5TEjSCZJk/MHN4SVZ91SFBMQk7vExKMkzUNGX/7eaIl2omf
	MTNY6zd2DNArmo7xtcnhvCa0uSJtkDlqwq6RA3IVecax7HANiChA8znj+2Pi3KUUxUz3PosArDC
	6AZS1KxrI8H3dBJTaxKOd3OhqPhDgG1Hq/QcW3PQS+VC0QX2qCF+4iMJ9ruy6PPec8EA2Vn5Jcl
	z4ymB74M4/+xvEMFGrPIj6bFbOL67gJkA6UTLyl5k3YNJ7PPr1iRHvH9njY6oNtCvO1KjgBRtr1
	XXybBZnm16HdQaeHZEM3danV3Q07KXUEBHt+rkwWSfJkOC55R+hlwELmUGHWZMUt6SEbVP0e/Uh
	gxt4x8dplrgiLpzOpTZbU1f3ji9fh7N3KlK3+8yYTLit9QL4Ct7C4V4eXF+QvlxxCiYq1Up2POe
	vPWBUkKRflNhkbjZPxO+hSmX3UOdF379cZ6Iw==
X-Received: by 2002:a05:651c:305a:b0:3cc:c3e5:6c3c with SMTP id
 38308e7fff4ca-3ccc3f4b731mr21505471fa.7.1798824561466; Fri, 01 Jan 2027
 09:29:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101152516.J9hTMKOt-lkp@intel.com>
In-Reply-To: <20270101152516.J9hTMKOt-lkp@intel.com>
From: Willem de Bruijn <willemb@google.com>
Date: Fri, 1 Jan 2027 12:28:44 -0500
X-Gm-Features: Aa3M54qplPUjj4bpUcnTDsrj1YDtwpI3HuC97zkOnCT-qnMZjA5buGoIExcgvXk
Message-ID: <CA+FuTSeME32b9fT6SwWZRWJ2kypcOY0uToQjDz5pwTG5=s0nNw@mail.gmail.com>
Subject: Re: net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts
 &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)
To: kernel test robot <lkp@intel.com>
Cc: Maoyi Xie <maoyi.xie@ntu.edu.sg>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Network Development <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 9:30=E2=80=AFAM kernel test robot <lkp@intel.com> wr=
ote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
> commit: 7ce5556f255a680d80daa31b1cedecf7f89e2c22 ipv6: flowlabel: take ip=
6_fl_lock across mem_check and fl_intern
> date:   8 months ago
> config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-c=
i/archive/20270101/20270101152516.J9hTMKOt-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 9=
8b2966e5ed3f91141d9dae4ebde87cb32d12a89)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 7ce5556f255a ("ipv6: flowlabel: take ip6_fl_lock across mem_chec=
k and fl_intern")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101152516.J9hTMKOt-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts &ip6_fl_lock is=
 held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_loc=
k)
> >> net/ipv6/ip6_flowlabel.c:467:1-20: mem_check() asserts &ip6_fl_lock is=
 held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_loc=
k)
>
> vim +213 net/ipv6/ip6_flowlabel.c
>
>    207
>    208  static struct ip6_flowlabel *fl_intern(struct net *net,
>    209                                         struct ip6_flowlabel *fl, =
__be32 label)
>    210  {
>    211          struct ip6_flowlabel *lfl;
>    212
>  > 213          lockdep_assert_held(&ip6_fl_lock);
>    214
>    215          fl->label =3D label & IPV6_FLOWLABEL_MASK;
>    216
>    217          if (label =3D=3D 0) {
>    218                  for (;;) {
>    219                          fl->label =3D htonl(get_random_u32())&IPV=
6_FLOWLABEL_MASK;
>    220                          if (fl->label) {
>    221                                  lfl =3D __fl_lookup(net, fl->labe=
l);
>    222                                  if (!lfl)
>    223                                          break;
>    224                          }
>    225                  }
>    226          } else {
>    227                  /*
>    228                   * we dropper the ip6_fl_lock, so this entry coul=
d reappear
>    229                   * and we need to recheck with it.
>    230                   *
>    231                   * OTOH no need to search the active socket first=
, like it is
>    232                   * done in ipv6_flowlabel_opt - sock is locked, s=
o new entry
>    233                   * with the same label can only appear on another=
 sock
>    234                   */
>    235                  lfl =3D __fl_lookup(net, fl->label);
>    236                  if (lfl) {
>    237                          atomic_inc(&lfl->users);
>    238                          return lfl;
>    239                  }
>    240          }
>    241
>    242          fl->lastuse =3D jiffies;
>    243          fl->next =3D fl_ht[FL_HASH(fl->label)];
>    244          rcu_assign_pointer(fl_ht[FL_HASH(fl->label)], fl);
>    245          fl_size++;
>    246          return NULL;
>    247  }
>    248
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

Apparently this was reported now, 8 months after the commit is merged,
because 88e55a447038 (coccinelle: locks: Add must_hold.cocci) was just
merged in the v7.5-rc1 window.

It's a simple two line annotation. I'll send a patch to net-next when it op=
ens.
