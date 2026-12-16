Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410260;
	b=XNqhm7RcIBaDG+xXP3DDTZJvUo5sYPU9ekavE9Q/Ntb2MLRXp12ubFh4pB3ZF3mwZ2S4
	 zC6KnCQXInaREOYLDOK2Su+Eya4k+XioZxWu95gcGNb7aU2tBHxn6FqWhoWI5FMXzDWWE
	 WiYYgvN8VV7tUDxuGHPyaqLAGHHNYGhRyBhJbD6kqeCljRA2lm4fa3fZ48flDD3g4HRFU
	 4464S2Z23oWyczzMSLFuPWvQ8Ze+3udHJOxorrlE+oidH+s+0Lp+69nallbZEgGDtqGmc
	 ys6CIMZJ3fDGztxZyZ/7wHmI65U8TAISK8Ikd/NSWa0KcnyJDf5tHUVGzNztShK+ilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410260;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/Gq8cx8cWXyRgoyCCICyAmj93D6g7L9JKlsPKu7VcNE=;
	b=vySINRhHaoPCkkDtbc02wNckBMLFbJMSOCYC+KY4dYMW72uTGGt3BfuiX5I0Ra35Ig34
	 6k+/0DuI+1elml3PjFGaGy3kGbh3RL5X+StLE6wZvVG5DfxcyPJGIV4ttS9/R9F1kMxFJ
	 9NV4dw2gWcOtStfLJQTD0m8r/UX8NvQAftEjbFjPoMt6fE5MnvW2Rm6pGDKxf5bJ9sHs8
	 J///j7J6vUFxjN0EZWEX7mFQzpBZr7XKzslJYefcQqpLbEN1unHp/D81ShmjBSbHc03uv
	 OWaqlF1r/JuTPSMksZTZmBmN1FF+Lgr6nle8UHyB2W3hmGRA9PeoGagLXzE3QOGrIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA3yhhZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359F8606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA3yhhZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525111F01566;
	Wed, 16 Dec 2026 08:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410260;
	bh=/Gq8cx8cWXyRgoyCCICyAmj93D6g7L9JKlsPKu7VcNE=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=nA3yhhZ6ESs1eTffw3K8CF8vQeO0+x/Zh1yIH6+inF8/CGqKvx1ol4dZLpMmBZN0+
	 cXwrJbDxIET+ZLJ1Rz99ITSdO4dNIt6GiMFJAQWGKF8FKr/FD5Gy8IhdJVlJ9b5ZwN
	 CSH/sEpDvS/Ryrqh1ZwnZNC56AoMxtGDwYvBNb64WI8nqLIMkgwuwE22IG82oFG7bb
	 oKO8nQcEJ8t5QAIgHh6cp9V6BILmlB3PHiJMv8+mUv/SL4gpZbq8MnFCmBJVn5ql0E
	 picUKqcVN8evTJtF7p/weaJytX/WGqOeq/NrG9tAkWvGf25sFv5/4r6GHTuVGS2UbB
	 qVmOsEFF2J3ZQ==
Message-ID: <680d6b6b-341e-4f07-8a3d-9692e77239b7@kernel.org>
Date: Wed, 16 Dec 2026 09:37:35 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 1/1] sched: Replace nr_pinned offset hack with a
 dedicated per-CPU counter
From: Vincent Mailhol <mailhol@kernel.org>
To: Qiurong Fang <fangqiurong@kylinos.cn>
Cc: juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 nsc@kernel.org, pmladek@suse.com, linux-kernel@vger.kernel.org,
 peterz@infradead.org, mingo@redhat.com
References: <20260825041320.2486529-1-fangqiurong@kylinos.cn>
 <20260825041320.2486529-2-fangqiurong@kylinos.cn>
 <ac2bb3d8-1786-4c49-9b46-845dd09738d9@kernel.org>
Content-Language: en-US
Autocrypt: addr=mailhol@kernel.org; keydata=
 xjMEZluomRYJKwYBBAHaRw8BAQdAf+/PnQvy9LCWNSJLbhc+AOUsR2cNVonvxhDk/KcW7FvN
 JFZpbmNlbnQgTWFpbGhvbCA8bWFpbGhvbEBrZXJuZWwub3JnPsKZBBMWCgBBAhsDBQsJCAcC
 AiICBhUKCQgLAgQWAgMBAh4HAheAFiEE7Y9wBXTmfyDldOjiq1/riG27mcIFAmrTM8wFCR1O
 HxcACgkQq1/riG27mcJ2KAEAhG19xBSkjiA9dtatvq2WJnGaes4SUmY+LSn7dh1Lf7YBAIwB
 lsMMmigMTk3Qgwymg1nT+Z8z1Owc/TGtRlo4ZcwMzjgEZx4y8xIKKwYBBAGXVQEFAQEHQJrb
 YZzu0JG5w8gxE6EtQe6LmxKMqP6EyR33sA+BR9pLAwEIB8J+BBgWCgAmAhsMFiEE7Y9wBXTm
 fyDldOjiq1/riG27mcIFAmrTNKcFCRUFdT0ACgkQq1/riG27mcLEVwD/VmnQtTf6yhowaIFj
 AjUtwiyQz9ja4NRu9GOvz/pb2L8A/3QcADR0dcxADGsmOiBpN2M9KI7nqdNIq3VPM/3/5fcB
In-Reply-To: <ac2bb3d8-1786-4c49-9b46-845dd09738d9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 at 20:49, Vincent Mailhol wrote:
> Hi Qiurong,
> 
> This clean-up makes sense to me. Not sure why it didn't catch
> attention. I think it should be resent, this time dropping the RFC
> tag.
> 
> I added a few nitpicks, but it looks mostly ready to me.

Hi Qiurong,

Are you still working on this patch? If not, would you mind if I picked
it up and sent a v2?


Yours sincerely,
Vincent Mailhol

