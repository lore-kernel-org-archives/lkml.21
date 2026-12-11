Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013627;
	b=KyOJSA45WTEs0Xv7+RF06ZMSXvfm+NKrbiGq2D0kpTdg+H0jbMd8gFNZZ/T99/8U0y+l
	 YrlhNzEkNm+SS4q6HWCxZ2mO/ab1HfBvNWTCF0eHb+KtPdNncf2fdUBn5snVB7K9y4WeP
	 Jv2qzeCQI9sgJ1B/4KCAykJ2xjnfu66p/Jb5S3RELFog6QHKIgOakHewLYkIeAus/Dn7Y
	 r/6UEckVa2FcK4JYmCvLQc870Tpzugx/i+MG9jHsGL+m/0fBuLnH7A41OSCKNX8wxCe62
	 LI8tkyp2FXXEct1RyLctOK51DECJdIS0xbKxCUld0dDl9dSd3bno6vsQODQBnV4cyVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013627;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=sdUjYJQXB/+1dkkulyFKNeydyhnEH/asOgwhtg5FU50=;
	b=ucisP5B7He1ZtYRQHoIEbnYRwESnVet1vuws1zmguI3rUwipxY4dWl426BBMzy5yYvVN
	 6c3R6CHAB435dPAT+dX5V0Gqh4JgIRz7H+s4Iz8Vge/ecICFbd3mtimt898jdu6mvLgEw
	 ij0WvMsrxf52QP265diVfhseblDU5IflomcLc6Qyhsudi2A5p+0YZPFe11PGcbLj5J1k/
	 pJZOkOLi7S+6BMDPPc7XtOvosuINnl05z1j0BDFTAoyFdWNXpfbt5icjHCHwapZEAHK7q
	 NbdiJZ5Q+4PBPkVd88FcBq5kusBNfa4ZEUG6aPzXBZwjmQKB4vpCJbl+6HoELJ0bxmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ObFjNlhT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MPinUF+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EBB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ObFjNlhT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MPinUF+S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797013626;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sdUjYJQXB/+1dkkulyFKNeydyhnEH/asOgwhtg5FU50=;
	b=ObFjNlhTLbXy8i2BdfbIuIawRNVussE5+AkoOjpXB9gVnrFom0cowM8C/jGbrmDQnkz1T2
	KT9OlbtcnHFc/ZIKDx0yiJSxDfX6N7z6/a4no0+z2S0CUGiOyb7X5NJ2V4zoGyJqRhoAGA
	1XpJB0eIwWQWDgPLEMec7G+5DTSUgvY=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-Ou9IIPeOO0Wgi47cBHHYbQ-1; Fri, 11 Dec 2026 18:27:03 +0000
X-MC-Unique: Ou9IIPeOO0Wgi47cBHHYbQ-1
X-Mimecast-MFC-AGG-ID: Ou9IIPeOO0Wgi47cBHHYbQ_1797013623
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f033ea9894so290102e0c.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013623; cv=none;
        d=google.com; s=arc-20260327;
        b=bwAqshvhgwHMWfIzkOGqSTlzpeHiex59/bn64dv8X9AnfhmhEFbqZQydHHQm5Sw7ZP
         jdIYYQIm5vLhorVLI4Y19CaIIN+soKcJaF4GnqnbsAqt8WQpXkhORNwSHGtWatpGluE/
         kTZLOliheYkqrhbxnF6eFN5XIN0/yPx00SnhnbRXobrPobpqnhVfqIlQQGjxF7IrUjuf
         SrEadfhjulaAXSUtCepDPmtQyZ9ZWsgJRy8T+h0ZCfbVF7wzeYtQkUpsZx2i+lhkfAKQ
         t4TMA4lxd7r0fukjMDVZiwmGNowt4caQvubO8t4ibkg3wS3bmVP4PTGD9f2UNM4DiBl9
         Mb5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sdUjYJQXB/+1dkkulyFKNeydyhnEH/asOgwhtg5FU50=;
        fh=OydJqMrbd55jK1IYzNJvba88WP8B6rBM8TnhMsujVMs=;
        b=n1lE3GcAUWfjP0iiF13UhNCMO5PKF8eoKI5ZY0UYiGCFZ5ma4iAeXa/4qORkKdUxGI
         K42d0O1NFx1Svu71v30KKKdyoNcxY1QF9nSMD+FV+zAHkQWfbbEH3RU9XwkQQ9g1CoDZ
         wFep2ODPqVrB7RIj8nyUO0ioYdn1Th8phwxkpv3J7sJm79u380FFKddUx01LqyDwHndm
         M9LTMJinS41TGE16VBiVam4CBGRd4g9CRQhFbk7PDCSr505INzaU4lwOTuXbFb35XK2q
         7NeqiQQBo8HF42bdx6rEcWEuEa+nnExKvO3JftV+WbT+HflObZlxPzDWqzDu5MpCFxUN
         xlpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797013623; x=1797618423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sdUjYJQXB/+1dkkulyFKNeydyhnEH/asOgwhtg5FU50=;
        b=MPinUF+SAfmyBKl6aiPP4881f67lWqmM36p93Ozwxu8OO8uwFvkze2yB012xLSS9m/
         FXxEiSY6bgAB4nHsQNnclv3pluwRM3c/PGEkqEu3h+600fcn/zBHYhcd005Fj2yG/Fr7
         HRNkcWd4G0otspwlttpi0uUmvt+VvWw9kdF0XmOnfo75sS0Zr9KOOPlVtDlUQZW4wRXe
         xblW94520DENSlpqpIyCuVkK1n0rXTkzzSMag5qWzAK0lASOYzEC8e7s2sEs3QdvvARZ
         GOPPwbc40IjVvtOSmBO3elviFTlsgUB21b4USh6abPjgzdonM6Kmv02iPPaCjnLXPtTv
         q8GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013623; x=1797618423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sdUjYJQXB/+1dkkulyFKNeydyhnEH/asOgwhtg5FU50=;
        b=qjLt6znnR2DeK941eIouo+r8TOh9uj6D7NZyn2VDXq+VKom5J0kJNqyGSVDsdYsBqR
         YlsaOo/ns0t7wc6ie2oJwVWK65KE2y4AVn9TsONecj216D9V+HyZn/pwPrrgtiCdYo9D
         HXEiFiJrrYgdQNkSL/GVHBOCxoDDPxzYDs7bK3E+KjIEZV4kVhLMihn+4+cmXc1ySq5b
         g5IHW0NQqMmkydxw3ht5oCIIlHoek7a812iPKtxE8rrpfUmTEONfMz6Elq/iy6pqzNkc
         RZdWJNH5cteVj48dYKAVUKD/sQ01jdoVCT4HLugAzxqPXZuR6C43ACyilTHSyMAK6Xqs
         DdBA==
X-Forwarded-Encrypted: i=1; AL+hErEmhnYktZU08e4jAVkBtGnKitxX6uzoH0cy4WdEJa/LJMpeB11d+4hBv+tt7eecr35ZguNUhQeMx1sPGko=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwT6Y2D0jPHA5Y0YIedBDMEgBJLMEMhefs0AQajB8s5uTF3hLf
	73ESkKQvzOhPItiRe2Q/KBGpdztYeUR+bR1FUgCja7ShxtX0qDzsPgyACLMJOPKA5zorPdCEAlO
	uNGWP0qyvDpVeGpZnzQ2iDp4UtsVQXBLBQeYDB3bzraKs6ou6YvfotzlYCV1J7b1lZ3gMO+i+l5
	/mJTEObhp0P2KnauJuFLX2nXT2VNC2IAoeNhu7Gk4O1NhtJ3aatEk=
X-Gm-Gg: AZFdTZeltgnpADQTZellAGUmnPgcQ26K8ItO6FOa0Wj/HYsb4fzbkFFDCMXyxJquSim
	i9lySIBoT2XeG5/4EMAYy/CY/D2wiURT7QlBOgmi1g26KWX+cO22cDd0VdEu6CkXWQp9o/w7cMD
	i9uceOvT49WWPqT0DdsOOoClC4o1y2WVBi+6RLnMBWMDwkI0dDhkcUpHPkh8jSBBZlaYc=
X-Received: by 2002:a05:6122:2886:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f0676d58cemr3133582e0c.23.1797013623111;
        Fri, 11 Dec 2026 10:27:03 -0800 (PST)
X-Received: by 2002:a05:6122:2886:b0:5f0:52d8:1b69 with SMTP id
 71dfb90a1353d-5f0676d58cemr3133550e0c.23.1797013622704; Fri, 11 Dec 2026
 10:27:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com>
 <879c23213859f24b12a23530d6ae849bbe504b6b.camel@linux.intel.com>
 <avxDmPs4rs39NC9O@three-body> <avxGoEVvohbK0nUS@three-body>
 <CAE4VaGD2idBi35zDQWCY2ybB0spz+tKEX5=59O5U5tBbjGuYAw@mail.gmail.com>
 <av2tdXOhCjMgLHsq@chenyu-dev> <CAE4VaGBf__ktY48MbL3FkG4TvQaAQDUdhRKphjivPuou_MmhRA@mail.gmail.com>
 <CAE4VaGBTfpHyZcFoL=2SvFf9-9tRxqkKUv4zJT_ae-f_SgxkXQ@mail.gmail.com>
 <7179817428fb6bb18878601ac9c6d51c1bbfc7d4.camel@linux.intel.com>
 <CAE4VaGBScmAPG73wJjC_X_aXpNM9Uub1CDmkxpCov890tN1SUQ@mail.gmail.com> <axwveOsa+q3RKcS4@chenyu-dev>
In-Reply-To: <axwveOsa+q3RKcS4@chenyu-dev>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 11 Dec 2026 19:26:50 +0100
X-Gm-Features: Aa3M54r-Ct73LvGjHORoHfDXhPj6sVBMcLrI4ijuzXCRwebnyJ9ZJg44HlCXDWM
Message-ID: <CAE4VaGDDQ=KcxPTnvv_Y6Bu5b3kAA90hXwM2Y-c3tZv-nAgAuQ@mail.gmail.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
To: Chen Yu <yu.c.chen@intel.com>
Cc: Tim Chen <tim.c.chen@linux.intel.com>, Chen Yu <chen.yu@linux.dev>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, Madadi Vineeth Reddy <vineethr@linux.ibm.com>, 
	Hillf Danton <hdanton@sina.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, 
	Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, 
	Vern Hao <haoxing990@gmail.com>, Len Brown <len.brown@intel.com>, 
	Aubrey Li <aubrey.li@intel.com>, Zhao Liu <zhao1.liu@intel.com>, 
	Chen Yu <yu.chen.surf@gmail.com>, Aaron Lu <ziqianlu@bytedance.com>, 
	Tim Chen <tim.c.chen@intel.com>, Josh Don <joshdon@google.com>, 
	Gavin Guo <gavinguo@igalia.com>, Qais Yousef <qyousef@layalina.io>, 
	Libo Chen <libchen@purestorage.com>, linux-kernel@vger.kernel.org, 
	"Luck, Tony" <tony.luck@intel.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Philip Auld <pauld@redhat.com>, Joe Mario <jmario@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen Yu,

On Fri, Dec 11, 2026 at 6:25=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wrote=
:
> It would be much appreciated if you could help check if the following
> new version works for you:
> https://lore.kernel.org/lkml/cover.1796981894.git.yu.c.chen@intel.com/

Thank you for the series, and for keeping us in the loop.

We will start reviewing and testing it next week and will report back.

Enjoy your weekend!
Jirka
