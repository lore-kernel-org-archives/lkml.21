Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039811;
	b=xgi/2ZyAvxEEvLQPWxAuQxsEa5vqlhwtYM2wPqND+Cfpu7qhhOxnaP8QVdsp01SR2WWR
	 ute+Am0zOOWK/Sau5Ynvk8wIsmNMQku3rJgqhe7CxMGL+ypccARFUCzXSt2ZQZoE64gWs
	 58mqQU9KtZUMNthWw08iGi3X0KM9IoBZ+3ggYD+82PiSj0+OVLTby1tYcYr195fjUgIUu
	 gj+rlXTeBI65n4yLcJx4Z/VcSbCjqqGjLRO51sJ0R+rg5Jzm0ZBb0GW6CXltsZfYZTPKt
	 G2L37iDhuNAv+2qFdrFlbYdJnhIdQ4oHwCpd2pJL1ZDehxshx+NwCUSQwqXNDxC7VgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039811;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGTUTGczEXnqyTdv/uYRIWaGzol2h5MUW2uxiBUDqc0=;
	b=MCy+/nVKgcsamxEcFE3OQdseP7tcQ2WPdhfMeqjT5DzqVRVMEQiRRYLKarNJykPa0u/x
	 AaWrRWVsn4z8RyQiarxz9b+7bLWhEF3ilsA8T7AEzguhc+WJxtkFHVLWyeqmcshtv8dFV
	 Cr5drs3uQRpWYKbEr9M2I5kN60rpYg4G5Wa5v5WaoqAzVF+3IC89igzTS3aFY4j1cuDB4
	 eDaLphPPciRidEJpUyoqvAglyrKo6dRmz7SIWRnHXLKEGeEqJsVAADA5+DLBuF8gES7x/
	 S1OIiAFZM/apS99eAU1kbgQDRLydTmLSvuJsqx1MuH/UBlgoGAirpvdhT4F0SPc2+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcivf65Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE7E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcivf65Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72A41F01562
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039811;
	bh=HGTUTGczEXnqyTdv/uYRIWaGzol2h5MUW2uxiBUDqc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Kcivf65QG5i24RAKxGTirbQJXWvbQ/bFxKG9vFNreS0Fa+IKKmLS8Q+cOjDlYvfCM
	 8EV/Yhhsb59DdOAa2Qh2Dx1iuVvZWJAj7lFkqqXe+Qk8C1uuq2HtjcqeIt8NlufG14
	 7QMrPK7uiPypPNaC+b5JtNFMiS2nbl380yqgKJc0h4ZC5Wlhq0znRVdGYm+wp85vF4
	 zfDi1ahOyQKljjX5dHeDFMF+5p1qtGeZEAOKOn0EtV+WqvvVAPwuJ7jcjtMi/4csqL
	 rA0XMYpj4ILKaz1qlzDfa6StVRv7Cd34gNrkoUU1rBGrPti3qN9hZYAosJ/tRu23MO
	 lFKU87/Ak5KIw==
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1719649a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:43:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkyn13oik9cYrcSjKuz8Wv3a/LmfiCXxeFRlXEG8OLMk187ONYO7a6OnCOwt3SXKEKcT5n1voUidF3rc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Gu25M4rlGAiR+X/Axkuqwx6P6dVsMWxMQc+Skly6MRdlR9FO
	MrGNWE4C4s8Y64iKDK+fkMNl65c26UKhyKB+bSV8UjGdChgE2tlA+GhiT7r8a/HWQrpyyzLhrvT
	FGwi0aJdXAvoCnMOBLvfZzeivTO6hiVc=
X-Received: by 2002:a05:6402:c51a:20b0:6ba:2b11:9e21 with SMTP id
 4fb4d7f45d1cf-6c36c66db2emr30135a12.23.1797039810323; Fri, 11 Dec 2026
 17:43:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211142232.51609-1-joasantonio108@gmail.com>
In-Reply-To: <20261211142232.51609-1-joasantonio108@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 10:43:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_ieqF7NtaLhOmqGR-wVs4xcqk2KeLYRJjGYX4KqcgvRQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzXfuCLUC-E8MZ8MDbGGSkByARtqdbP6NuSwZWLay8eI-5WTzLLVU2tYg
Message-ID: <CAKYAXd_ieqF7NtaLhOmqGR-wVs4xcqk2KeLYRJjGYX4KqcgvRQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: reload the extent inode array after retaking extent_lock
To: Joas Antonio dos Santos <joasantonio108@gmail.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:22=E2=80=AFPM Joas Antonio dos Santos
<joasantonio108@gmail.com> wrote:
>
> map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
> extent_nis under extent_lock, drops the lock to allocate and map a new
> extent inode, and then retakes the lock to check whether another task
> attached the same extent in the meantime. That check still walks the
> extent_nis pointer read before the lock was dropped, up to the current
> nr_extents.
>
> If another task attached extents in between, the array may have been
> reallocated and the old one freed with kvfree(), or it may not have
> existed at all when nr_extents was 0, so the loop reads freed memory or
> dereferences NULL.
>
> Reload the array pointer after retaking the lock.
>
> Found by code review; build-tested only, not runtime-tested.
>
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Applied it to #ntfs-next.
Thanks!
