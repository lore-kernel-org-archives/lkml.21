Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751939;
	b=04jMmh+7cc/21dmZtgUGSNRMRvO5cYsaTq76hSzbbMHs/wN26ZtR+mFtXnL/OkBMHrMc
	 PzxBwYl7aPFxFeC8lbZqowFcV4iz5vA3RfwLXZ8KscxxrYB2qG7yrdVGLpD16/65ZifH5
	 ukUar0B+F3vEU3JId5P6C+EJBiwRCTwsRkhmQ8ejdTyy9oq893xBVQpobt0UDdmGpsdxW
	 hGzesT7x6pUSgsvLJr//Fug0NXBIEWPLswYeYP0eqsjo+hLNBjh/FqPw4asV15Bhbw5Wn
	 RNUTrPpBUiMcdSo/NNNeQat7NbVcuVtcZ4dgzJoA10cTb8HApuDxbxTQu3nCYxHYtzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751939;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Dbwogc6cJ7FeqcjFJelYo6vvtBrbARWEpjVOsJ6ol2Q=;
	b=umhYqXoIWgSU+Tj8pHzux+KGMeS4rKTkETw8Y9vpq4oi/vrwOcHDUQjkiksdXnfoseIU
	 7n7noxkEMHcYERLRqlOM7zjTQadHZcNXuDHv8jXOwJFgkL+RApYpyTLhM9RRi+lO5oRdU
	 TdBm+xSvjSyKaM2t0CGaHMtfVd4mc/LpIvaf9rwpnz0HWQds57AgUFojuRhRABymzY+hq
	 Ns90iMOHcuwCUXojkTv5CCGYNgR9+xQlJUcbvEzIDV63k+mylJX8uML7DiM3j5TFnnZUO
	 pL0hpe9Xcjh/j5lB6l3AIqtncJ2Fkj0kSKpD03K++ngcuR9xTFWPZkyJhm1WNuSQUPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=paulson-ellis.org;
	spf=pass smtp.mailfrom=em992990.paulson-ellis.org;
	dkim=pass header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=jjbbBSgL;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B9B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em992990.paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=jjbbBSgL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=paulson-ellis.org; i=@paulson-ellis.org; q=dns/txt; s=s992990;
 t=1796751936; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=Dbwogc6cJ7FeqcjFJelYo6vvtBrbARWEpjVOsJ6ol2Q=;
 b=jjbbBSgLd7MFnE+gQY+NuPKBAsEh/o76WfbO+L8fR1l/koE3U7zAmKf5SLuIfKtXZh49/
 sV5qL9HdhHcH2NKgqOXZXCKJWLGZdCPQ6NatGfrftxu2jtwkfR6ZhF9mz9KherLI8A1tR/e
 BrTmkVEdwNntQIk9LGGWZnDcLT6ZPVIIUqTI9Z/cDu6+Etl1n6J9oO2GddTw+TuuVkTpuwz
 ufUei0qi9Yid/0WsElwHPIBYildAsIBA3n0MOJy2KSnk/pljvB6KUvJlFBpmQVkTqIgt4FN
 SIiJkT/GXCQfKltNcc2E0Ld/ylA2iXIvjzfk/UoqrSjENac2jZ23QtdkmSTQ==
Received: from [10.133.246.224] (helo=mail-ed1-f50.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <chris@paulson-ellis.org>)
	id 1xazFu-FnQW0hQ0nOl-HK02
	for linux-kernel@vger.kernel.org;
	Tue, 08 Dec 2026 17:45:34 +0000
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so57726a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:45:34 -0800 (PST)
X-Forwarded-Encrypted:
 i=1; AL+hErEc8yuftnQwOu1Ju1TwVZTweMnebYRfrYqjY1lWPEVuOJaddE2YOafolcnze+Em166954qufHcdjl72+9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzb3lGZnMF39FmdS48xgfaFgaszMdO7E15BUqxl4pR+e0TZas3
	jo82DTOjr29odA8bSgzdZQYgRv6RETqpwXmPW0cwFkbpjLk1i8viii43rLS4if5JNOf1aL6ZWCP
	Q3a7fmdUiB/f7rb7tPQvl7pAqptHki8E=
X-Received: by 2002:a05:6402:4506:b0:6bd:5e2e:7b40 with SMTP id
 4fb4d7f45d1cf-6bd5e2e82a3mr2691478a12.8.1796751933388; Tue, 08 Dec 2026
 09:45:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com> <20261208104208.125856-1-dev@deq.rocks>
In-Reply-To: <20261208104208.125856-1-dev@deq.rocks>
From: Chris Paulson-Ellis <chris@paulson-ellis.org>
Date: Tue, 8 Dec 2026 17:45:22 +0000
X-Gmail-Original-Message-ID: <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
X-Gm-Features: Aa3M54qXH5Fu7-4K8UwtUnqrSW82o-UDV9PkvhMZQnO6xo6PtcOHHa8I6KAAKtM
Message-ID: <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
Subject: Re: [PATCH v2] x86/cache: Restore AP cache state while bringing CPUs
 online on resume
To: Andre Eikmeyer <dev@deq.rocks>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	linux-kernel@vger.kernel.org, rafael@kernel.org, linux-pm@vger.kernel.org, 
	lukas@wunner.de, yu.c.chen@intel.com, Juergen Gross <jgross@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 992990m:992990a9tohFO:992990sIjReWnLp8
X-smtpcorp-track: X5C8gjwGJQb-.E2UqiCKypVet.7PsiMgJny2w

On Tue, 8 Dec 2026 at 10:42, Andre Eikmeyer <dev@deq.rocks> wrote:
>
> Chris Paulson-Ellis reported the same on a mid-2015 MacBook Pro and
> proposed to set up the APs right away when the MTRRs of the boot CPU
> changed across suspend. This patch does not add such a check. It
> removes the resume special case, so resume takes the same path as CPU
> hotplug.

Hi Andre,

I've tested your patch on my ancient MacBookPro11,4 and it works for
me too, as you would expect.

My conditional approach [1] was motivated by concerns about the
correctness of making MTTR changes without disabling/enabling the
cache that I described here:
https://macbook-pro-resume-delay.pages.dev/journey#correctness-of-change

I also note the comments about mttr_mutex in cache_ap_online() which
suggest that MTTR changes are not expected on resume, again making me
worry about the correctness of both of our approaches. Someone with
more familiarity with the code than myself could perhaps offer their
opinion?

A bit further up in my document I described my own attempt to make
sense of the history:
https://macbook-pro-resume-delay.pages.dev/journey#delay-of-resume-changes-on-secondary-cpus

I couldn't work out the motivation for why d0af9eed5aa9 waits until
all CPUs are up before restoring the AP MTTRs, either from the commit
message or from the mailing list discussions. It could be an
optimisation, or could have been in some way necessary to fully
satisfy the synchronisation constraints discussed in the commit
message.  I don't know. If it was just an optimisation (this is my
guess), then there is no information about how important that is.

Regards,
Chris.

[1] https://lore.kernel.org/all/20260204-macbook-pro-mtrr-resume-fix-v1-1-25fc4326d06a@paulson-ellis.org/
