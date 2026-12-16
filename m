Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438904;
	b=0zqJFKncrKjqW9dXoorW1S9t4i3UJTYeRWDsnGJIzVFa7w5SwwFr3QIOikhxxxfok8ig
	 tq1/U5+SqUog1ghhJYxhAHJb5Cj15g2hfUlSol0ykIhV79pDxLb9Wz3yY5/vdgME404tM
	 uVJWKD6ww1vdInFDo6+WkPU8LN7etPMbH7yohQKPYnZKDqQ4s7WP+quh2Cq60+doXeQEp
	 i9ObbAxkbCS12034RdMC0nT+CzMhVqZMJcjJko7JRMmUDwF/x44HHcIx0yG5Opnlv44GX
	 6V5nZyVtyuIPcVmfFqbWf/AF7I4sae1LJdXZaGxQzg/jGrVxO+5aO1xGwfp4Q6JNm9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
	b=LTbx5tMGQkRwKnrvrPFUyN0wSOnDlFDEUffC1+Or/jWW1QgnyfWIEr7XfWT6aY5PjNYP
	 51csehCvPAcmnrh1S9+8gMxWBmdKeDfK12Q+BW9xPJS2UGkcSYokFFmyFrxnnSyaDA6Td
	 j5Eiq5C2km1DJ8uaNjLEAxfgTBjqz4oqkWj/xzaYjrQxzyqq3Mt+76ilNlUP9tbtYVZsN
	 emWPCoIZoq+7KVw6jQNXzflKtAlfboB31upssNDEluZ9J228308cn39/Nk1d1JMQ3uDRu
	 4S5Dz4k/DcSmRzZpMjHJfDcJV1HJpOkKzB68xL383yY39CPOetM+RoMpFdhOjNixghQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD7NM6vd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F141B606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F141B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD7NM6vd
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b89ba69c7dso1676741fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:35:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438902; cv=none;
        d=google.com; s=arc-20260327;
        b=q0fewEuXC1tP8DQwAsGfg4jSrgvB9JhKF7ks8lGG6qhiJGYCNbsWJdvYOzJIKXGUXY
         WjzsE3U6nqOKj8g0jTa8g5emS81y1NqO652W5U4U5JWT7Y4oXA6kPbFzrOCha7MkXbA9
         /m2Pc/qoRcIOmtt38RsURvFGsFsizhF1xe2ay+C01ZoQOUUCMsiQqdNfakeDKXTV0vvB
         3nVibNdPocdblafUqg4Pu70RWOLPOYCv2Rx16UqHJzba9WORqch1qSf2CzGtDDBReCzY
         9jxBmwocI8Aq8nOEIVFYR0RdBjdgBiJ6fXvUOkrN3/PYb9x5+N15+fAwZK+wwE0iXZ1b
         BJrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        fh=RNLvRJem0+n6OLxyQuXh9jvsGfSVmi8FTB34mqFfUHQ=;
        b=RDagT7h3du2O0zYenkk4PGqmfVfBYFmlkIF3kipFI7GJjR4PZp80q2VBCz0G0RFNZQ
         B3KvxtReexkyV7K5hbzvbWhqrAIeldGzKZjfdpgRGRW8+x2gTcHIMtNnR8KT5V/NjPeF
         VTJ3zl0rKHFAtjt/kI8IEPhFCqI+rj06q3pcIRVX+x9JlxWeKax1EucFm89mP8XcK/8D
         D8VLLf+EI5RSEI344kD7v/A/LIalc05kvFJEqJOqc/RCwIl3FtexWDX5jTBS6jlmAVAR
         QjsMB7S/N090ldGFpY8xOmSjBwOPXOWZ3ZK7+v2czhQG7rqaOYq1bEwFn52xEcThUNG/
         v4NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438902; x=1798043702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=KD7NM6vdZ6CGjl4QPcASX979dug3oy4+zsdXydPbAycxjTTUIfxcpcdTwYgbPnk9dg
         mWz+V8o+gOLz4h43k9OlFK1GNtnA5G/VUZlWzw9i4AM9LF6IWE3wzfkl5yVaP8RoA0zB
         6ziva5p4W1UoSwWHSB4xSAfjA1vGnXQX+Jk/5r5Raf4PpPUmKQBv2vjNbpfperMAghRB
         QFBKx/fTdQofMKEZbFvhh6BlN1swhjZpBgcD1BdBvtLXKitEFHF7G22tXzM4/CiUeBrB
         xJKnEAwHn0lQ/FAu7zeF9A5J5yVp5drjWFcwkzOodOs7Vdx6bRgB4s8f9X+OTvxBP7aa
         A3rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438902; x=1798043702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=jNHMfW80HFVDYJah2XpQuJayv177qmCxohW+5TkYX04h7KcM7Wu1FLw5c0ZxrA2VzV
         Q8OiqOfTVe64D3dzEMQMKM+J3edCJho1yzczEKTFJwTFuY6+c8I/TkBprW5fYtMmdJ6H
         5c1ciElWAfUvX+ECyMvPNIRajAoFYbWuy1TwAI9kZD/ra+3Udl3ZSK3NY89JA03oboPE
         HMYcVpn6Ib/5BPc0YpTcXam2uGBP7NOX0OKxrLXeyV2bwV1p5irnk4iu5pM9Q9SXggdl
         cffRIDPew5dZLOJK7HHBxSoHJFS2bLLBm35gOxZqC+g+D29ifqFXBlsS+PJ3AUBlyK+e
         FYgQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ+JOg1HS7UMsStv+xlxQw13g450Rn0yxZsDJ6WcrOkn5FCGxpUeADY2FFk0y6XkW/RBRopRGobR7SfvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uExh1AVgPRjbl6VyjFkEZjfDrgsoF9PCw0H8Bu49lVEoDwRsP6h
	ART1uTRoNTV3tDJkZ/1wTZmOXGqO4lQcwbxKBeHr0iX6JSHGnDbMGNTWC61heGs3hSRCcfKmnLZ
	TweL1kwglL8cDFpO+OJxtYQUWyaXlFbo=
X-Gm-Gg: AZFdTZfOCplhAJ8FFsCAJcDGWxq9fSKgBZbNV4OM9XeqCmEKkNxLYDhJh6vDc5O3+ZZ
	sgOYXISjaLcTiN4xfTNLYsWKHUE+RtlSqKiKTEfygL0ZBabL8zUqWfm679bsGui+sD9W745tdJT
	xI8akUEAfGLXJxZjl0yMcn3TOVX1QcSVMb89oogQ0TcyayiLAgfSsFmtnKfidqn/0TO4sihtqid
	q4WEUJqVCAUz1QQSyXgj1Z7LFfjXKzbVRHK/NYsmvp65J6BgDEhD36WwcCsXX+n5ntVZUhgP0fO
	AHIoM33L6MIXlmIxXinLjo5NM/YR+gHarhFq2HUsyp1jJAWOGZX7aMnlj6+zPFHmed5/D70o0cD
	0f81w+HMTe7D9Q7gvKE9QlHveO9VFpyWZ4TeqEV6fV2RJruXfN8CzQ6DcAddyP+Xw4I23l5nK2S
	3IjziRzo9AIzcfPgeKxqXrhW8PYjFFfaOYcXn7shr79NtoninS9lABxwuHXveGGYJ5ICzk5cyrw
	HjLjSWsj2rvknSygrnUl2+4w9tB4PPqfceygSSE/FZ2aQD7Pi28EMiw8e2r1oBRiNz3qWQmeb2c
	8vYRf6K0Dkg0hLY4Rg==
X-Received: by 2002:a2e:680f:0:b0:3af:ed23:fb2 with SMTP id
 38308e7fff4ca-3b9c39345d6mr9328361fa.0.1797438901822; Wed, 16 Dec 2026
 08:35:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216160537.12916-1-ayush25khanna@gmail.com>
In-Reply-To: <20261216160537.12916-1-ayush25khanna@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 17:34:50 +0100
X-Gm-Features: Aa3M54qztovDj8emQRtZU79QyvprVZ-VXAEpIzOvaHwqbdY7n7GFD-k7b4D-aRA
Message-ID: <CANiq72=iaY+oD5thB9mOJ5EGvDOE=xwvGKRBOACm7S48dHs-CA@mail.gmail.com>
Subject: Re: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
To: Aayush Khanna <ayush25khanna@gmail.com>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	linux-pwm@vger.kernel.org, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, linux-riscv@lists.infradead.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:05=E2=80=AFPM Aayush Khanna <ayush25khanna@gmail.=
com> wrote:
>
> Hi, this is my first kernel patch. I'd appreciate any feedback.
>
> Checks: checkpatch.pl and rustfmt passed. A standalone Rust check
> confirmed that the two format strings add exactly one trailing newline
> without changing the rest of the message. No kernel build or hardware
> run.

Thanks for the patch!

Even if a code change is trivial, please do build your patch before
submitting it -- that is part of the value of a patch submission! :)

  https://rust-for-linux.com/contributing#submit-checklist-addendum

Cheers,
Miguel
