Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785730;
	b=fWAJa/4jA78dkIjJdGLrjnDlw4giFO28jC/ktlNs92mYf/Sx3CAQ3GHYihJpUyntY6oa
	 48q7enXsyzwteajv/sBQ92aHV3+QOSiOICFoTaqv90ok6fhgRejSVGv4gDrgc6mkohTaB
	 vXqJze8clTYfBR4M8S2Z4ijJoVVePkeqF1M3hJwK0uDuMGZgGzII0DWOBVgENP47sOMJA
	 /qUYqOwU3yJy9lHcduB4VajXjQ1Vq4lp2pB8wzciYnrvk+9Y3wGaI91jrq2wnUfp4M1Ei
	 pcBOrNJYEh769/KJrkUhAvgxz61A9n4lMlbFvqrc6qa6DRxi7PIR+5OKn6PTlxEEliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=LuOfJxzaosC/oNVbLdNckqmvcnPyBanAogC4Z/a8ZJE=;
	b=syrQ/+JKelyATE0+fN+u31frJ209msh0T0lwOJ+aw9jProCy32O1oGa/6y+R3XGkK/i6
	 iHipXlRjH2V1ruPFa3CUAQoJbnbZUhWBxG3h0ITef3JDMBJihSg5rDq5mvCJr4/hpCTGI
	 tWD0MYiMNfWHTyLLAmEpfm4MuuEoa579tuJT66pOp7szVtrreAsfpt+SqcsihdnwScKH1
	 USeXjt6UuWTNO0oP4NWIroCe6QUy/3N9v87ILSRuKNozl0r/7JUHp1m8RHKuHmgto6DAN
	 nlmiMRqWkRBAReXBwNrhfclY19CQOPpVr6rDztmvp2rOhPdKddmQFSKetsF8DzRUktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UIaaqTst;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE31606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE31606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UIaaqTst
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f2f2edb19so51245985a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796785728; x=1797390528; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuOfJxzaosC/oNVbLdNckqmvcnPyBanAogC4Z/a8ZJE=;
        b=UIaaqTstM/ODohnoVGYJxR9TxlyfaB/hZz98TyBNL0bsTQ72VbvQm206Tooy80ClKr
         wImJk+iqT8jCZibyazfcvl4X4iOkOjbkvxS04XnhvftRGi9FL+ycRJ9BrCjoBeCXCPer
         oLAQ3hgRSvjFNFYuTJKxkkN125DLjT6jraCNk4n39Kl3Xs0YYHlrnxy2U0zq8e6Tu7nR
         Aa+hYo0R2BzrKzEsEMlizsOmMZXfEfQmha1Lh45X7DYn+RVqdUXeCU38hpJDAkMgz5XO
         p2gH2IFxxkIcZLsNYApHkvh5pm+HO0SroVYV2ELMs9wpgmmgfdLVs9C7xAr5PH+R+zB7
         4b7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785728; x=1797390528;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuOfJxzaosC/oNVbLdNckqmvcnPyBanAogC4Z/a8ZJE=;
        b=lBvZL0+NO20tolE/DH4u7UJr2YptTdsuadFZTqNjWYplbwN/jqIHlE6cKc8hlT6yjz
         HxVnDNZw+CdCTsSMFmzKACKo+8zrUA54ZVkcedElfzczB+iDB/WlDtSqong4eDYNxi6T
         edZchn6zKDpAFLTjpEV+YjOxKypppwMuMCFutGXspvkfL/jlIfkv0tFifWil+nhBHFXZ
         LwzDc+83aGTWM7fE1lw02kkq9CEiRnpYtBgILGLHKVtJDtPUGNBnwph4tNG5y+y4nVQ/
         3Vex4AvjDDk634hwWYgNkS65JyE/eDiDgTGtisXF70hlE0iukCvo72hKkixpPDTcAhVS
         RvEA==
X-Forwarded-Encrypted: i=1; AL+hErFUosFG4bujMXTKIntuAFcXc7lQR39gzLxHvGBiiM/JYW6EE98UGyMRBhBmcoOFZyjPhUf7pVyQKFjdGCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cWqOuF4XAUKk2FjILiL2uij3sU4MVkjOCY0hgs7lnpwrY0i/Y
	rEfeL6a7TqnBSRboshwk3FW88fJ8QoWtwn0ld1iyaxkoGDmt+XYRi/1ZRvyEycPAfw==
X-Gm-Gg: AZFdTZdZvEW0M/kYxFDSBbTRCD8+pMVtoun3jV73pO1ClgOzVjJpS7DpA5NFHOuJNoX
	KkddvHDeQ0GY+LXKFagw5uvMc7BDViJ4Mr7MK8sPDvFyuOodKdBWnftBfvCZgY9844QtW6hfKTl
	3i+g0Qce7be2TbFbEvc69VALcVxfu5vf+8TsgDnuhgbPgkjZ3OP6/MsUIDwp/Nn4CAQaNv9uzKP
	vHjDD6fNoF2jbeyoBP7nVK6B5kyDZwlxVOAksIvWEbbkV6mVz7wUGKjoS4uDZyg1e2hDA5ZBBbF
	3EbNSYmyne6OUPrsOhd5duLujZczCWcNLMVm60AcZWcyiW7fmbBGDaTYFCgXWHjbDs+2Fqk9Iwq
	8SFgTIyF7D4Fk3f1E+CBd+iAKLuQqj54P5tr/3vAe9S7hYQavxAa3EWztv7TRmDJ7pyoVBdK0zl
	FYFZUXsyUfGKsgtCm6td/zfSTkCaOdxLdxklBPyTuRVog6dSrN+oxZG8c/H/HWxzd8bhngGMrFC
	SEYNV3Xr9NI1up3huyfrmBALvu0AFX9UNht9QoMBhlQKkybNb+Lsywpo6yCmdL53Ykb1PSr3hkf
	giMQWzS+sh8NwBhgkD2PFM91hgBVUb5ekqPXJWaq/F1Pqmkvx3fmzrS4NvZVhWgMI24lg8GKxJT
	9uIAO2xdxrP0HvbZ6yvTrnIhrgxLNVw==
X-Received: by 2002:a05:620a:1b87:b0:93e:90e0:d2e3 with SMTP id af79cd13be357-94ac2e84136mr255711585a.39.1796785728434;
        Tue, 08 Dec 2026 19:08:48 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac444e900sm74131285a.32.2026.12.08.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:08:47 -0800 (PST)
Date: Tue, 08 Dec 2026 22:08:47 -0500
Message-ID: <d719a3f935bfc6ef01aa3d85359f9c66@paul-moore.com>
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
X-Mailer: pstg-pwork:20261208_1847/pstg-lib:20261208_1629/pstg-pwork:20261208_1847
From: Paul Moore <paul@paul-moore.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Eric Paris <eparis@redhat.com>
Cc: Jan Kara <jack@suse.cz>, audit@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] audit: use rcu_access_pointer() to test  inode->i_fsnotify_marks
References: <20261202181412.4163569-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261202181412.4163569-1-zhangjiayi1014@gmail.com>

On Dec  2, 2026 Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:
> 
> handle_one() and handle_path() test inode->i_fsnotify_marks for NULL to
> skip inodes that have no marks before they look up an audit tree chunk. The pointer is an __rcu
> pointer that fsnotify_detach_connector_from_object() clears with
> rcu_assign_pointer() when the last mark of the inode goes away, but the
> tests read it with a plain load. syzbot reports the same race on this
> pointer in fsnotify(), which does the same test:
> 
>   BUG: KCSAN: data-race in fsnotify / fsnotify_detach_connector_from_object
> 
> The race has no functional effect: the tests only compare the pointer
> with NULL, and audit_tree_lookup() then searches the chunk hash under
> RCU and finds no chunk if the mark is gone.
> The plain loads still let the compiler tear or reload them.
> 
> Use rcu_access_pointer(), the accessor for testing an __rcu pointer
> without dereferencing it.
> 
> Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
> Link: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
> ---
> The syzbot report (in moderation, not sent to the lists) is about the
> same test in fsnotify(); its fix is sent to the fsnotify maintainers
> separately as "fsnotify: use rcu_access_pointer() to test the mark
> connector pointers". This audit part was not tested on its own: the
> test program for that report does not run audited syscalls with audit
> trees.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  kernel/auditsc.c |    4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Thanks for the report and the fix!  While we do want to fix this, based
on your description and my own quick look, I don't believe this quite
rises to the level of a stable backport so I'm going to merge this into
audit/dev and queue this up for the upcoming merge window instead of
sending it to Linus now.

Merged into audit/dev, thanks!

--
paul-moore.com
