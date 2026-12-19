Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661793;
	b=LQ21ZAzHoPqqmsMlZIx7iZ8IEQNHYUpQ2ZPWxqgTe1BD5oMwUQFsAACIZLwL96pfXeL0
	 WWFlP13vgBaY9y8D+/AGDXZwHwXPDKfi803RWfKKvufzdqUKpHA98JCJasT7r4iHnWz2q
	 ZqnYhQwsvdcqVewiid7+z/foi26SIrjRn4zBccCya+/xvNbS+mMjZ2+WsjFSDh7R9Nk/A
	 okxIDMHM+E8xn7B3MebaGvuy1DLywXEpdaU/NnWUTeBuSTyQ7DQntDvHtoCKi86vWM97T
	 2dsSn4qGJQxLR1vkBTu3TGWTVQ4iTO4Bk+GxtM0+Uc3X9Mw5eUCOxSt/g63uaZUnW1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
	b=L0pd8h0MP985kb3qbplZB9iHi89ntcykB9ZxP8FglZkn7od/r9s72nxLP2xWRTerRm/X
	 DrAnWlQ2Zk9IP08oUebnDbn6p1h/gMwAwkHpHifjdLdfrXhyJpVcD8Q16OvgtJZspX7us
	 Zw7mva3sOo8pNWHxCNhB1FPWuNOWWwFvpKl1QGVIAfS8IOVpW/3TUHAY2o6uecZsNSMUK
	 tCUkJlSoFamDujDiyr6xQvdEo8dBTNjatYU9kmq0BS5xDIcUH5+PwZsMGkWZaezDAvXeI
	 v7GryP9Nrv3mpPqWlyZJHhF54afcPzCQzQC+1Mc0L02+sPiahTqhenr8IcRIfkJ+OSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF293606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF293606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db35e7953so2223693d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661792; cv=none;
        d=google.com; s=arc-20260327;
        b=U3E3kHnorAkwwGsjhPnQlXr8jMIs6q5GJlnNg5v7fWNFK1dZZxwd6zxr6su3EzRleH
         tKfpFSiwFzYVLQGVNwVku3LAO+VlL8mpyuNx/Usl9qabrCIH469VNHxdzlh8D0DGFDiG
         bZG1Ni5h5R0KNmENDhL4UKkCYfru7KB+fYBdse4Ynb6oAUrcEhSf9qw1wuRXXMLiwSkD
         4BszXJMqq920MkodyqZXL9DkfbLOX63cw29vzTsNnLiTsyoi3Q8GdnWXCTF9vhbZPE9w
         p8qB6m3QBrCQgghsjJ1VW1TPqxqoQlKxwn94UycHl7TkbDcIAThnh1B4b6DEpQVPzZ4c
         ZQ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        fh=wjJZM59Ovscd0Lysz8DSbumMDxmT4HN23jlDxcS8asY=;
        b=la+thUM+P0+rJdVmdHZqqjWxyMd2FZNT4yVM7yhDoKGK/Lb2aX639kI8JkitfVktoy
         tDKiAH1tNFihWP2EuwHuuiqX9QNWMTOWcJz+pas/RJzXKyCXpAT7mCztu2/oXtS9pSn8
         dzidFhvftqbzU7tOIymIhPPyVCYio2aEfWiRjS+amo0G9YsM/KJiZ/af7wD3u0m1iLd+
         6zN65Ee0A5eERiKnNW7yfsSLFY1y6IZVNFrWFvXy0YRa+rYypWrQwiaGwrTdyG14FFVn
         28ieP7XXphN3yXXBkN41zbWMoREG+W//qxySGWe51ekXHrsBpBX8FfeXQogqZ58HMh9X
         kwxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661792; x=1798266592; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=BZNGgyfEjOwEEIuudbDPPOOyJECpe0cpSbEEZYE/t2d7Y369DeME1PUFHAbFIFVdzd
         usm/m4bffSBEa0qHivoGwVP4ZQKMHk9Ab4xIl6qpa4qyI0vhs7PJvpexYc9NlO6/3Dro
         EuO2uYRRVOzbCIO+AJtaGMBywXZ/ZiKlpSYOMzP4BoNwQcKuPFxc8l2U2ncHnrC/Uj75
         IYIgOFYUuRDmby9sr+D34LACxwFdTrSez6iE5mjDd6z7BDlghs5xD6cm01H/hhpK0KeX
         p67F+txYS1q4sTYOzpekhCse9CiY+GqqtH4rH48i2+1RjTHpPbE+5atWGHv3NhYASI04
         vyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661792; x=1798266592;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=ocPWW6Z9smpaLkRjGQ0cWcnS3pgr80qQtc3eSkwCgKEple+NaaxnGKm8k7tpTG9BnG
         8XnWrQJAqSKm385P+Rlgj+WTCWhXUh77zEn1dEkoJJoUEwVMa+uNFrCj8J8rNYDMtKNo
         odn6+uhskN9yq/zV7o3S2aqaw+xG2SQW5PXT083gYRglpiSp2AT7OLkwpH9l7/21Tyza
         tNwYazWYHx562F49dXyzFttSgEHAlzhqQnHks44eBm4vmTkV0lS3H5pet34TyHYEfYds
         L6HO9ax+/6DEIa+uUsMabiztvwQSU7pp3rZ9b9yQwXdJCjci70rZeVvf22Gca+kEGo1d
         KP5w==
X-Forwarded-Encrypted: i=1; AL+hErFInMdKMaTwFhoINz971gLVfdSIULa0s+m6jfOXH8xPSeTDDtVVIy8bwf6KAbJsn1DYG+kWhsttOMK9XaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqS32TsnfxJm6e0ZPpeZvQQMhSBky7Chuv2VlT+7S+Iidqqml1
	htGdQiSqoQyri9BkMGxO4msqxpbhSoGlazTaTtUv3wJCbX1kXMkCE107rSdxPceCdULnxWh9uSF
	jxhsReCQdHT8kvJors96hidG2srWr5aA=
X-Gm-Gg: AZFdTZeHT9AKhnmw1BGwkFrLYbadkGouSrx/WiqgtSY3qH0y0WFpkEoow36nWxMj7a4
	gPueIoY+srLn5JvwUsy4m+OXYSLDQeXGzQ1afpDcuIFalLLV+HVpKHFiwlziiBlhKZsnI76Y5nd
	p4jeh9JJ2UGrAWMkuDBeM8Qp4amutDJE6yQiGOHee542NE21AIW4HTc12Qz4uJQTqbYY1BMl6Db
	MdyMdZQZHIjRDYJoyfiHXegHfh8pr7qYywmwTJA9v5TlxovFeC5Lmx0gJSGhM5ZFS7i2anMk7w5
	cOJxJbSav6R3Zrm+ceyP1mDUJ31ZLXN1FrmmXfUgOgXvVLiKsvj5mZzQdDyeROxVY7kTfs8Lr6T
	HHd+rCwTaYXYdnyudm9pvFKdorTQNAEmg7pb/Zu2OwzvEwy0ne3LlgvaS
X-Received: by 2002:a05:690e:13cd:b0:67d:d80e:bd7 with SMTP id
 956f58d0204a3-681d9f96e41mr203461d50.95.1797661791798; Fri, 18 Dec 2026
 22:29:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 01:29:40 -0500
X-Gm-Features: Aa3M54rvEw5o0ujrnw5sbuxMguRBgsbGzFBAZkGuhATPBqNCRW5eB2WLCXrIRfg
Message-ID: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

Sorry, not a kernel dev here :)
Tried to run some repeat tests on my proxmox using the same
`7.4.0-rc5-cifslab` kernel, with and without your patch:

| Result | Unpatched | Patched |
| --- | --- | --- |
| Data written | 4.28 GiB | 4.30 GiB |
| `EFAULT` | Yes | **No** |
| Retry branch triggered | N/A | **36 times** |
| OOM killed | No | Yes |
| Full 10 GiB copy | Failed | Incomplete |

Will try to get more details, but Codex is refusing to do anything,
considers it cyberthreat

On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
>
> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> the regression appeared.  On the unpatched kernel the same race can also
> end the syscall as a short write.  The failure is reproducible on 9p with
> concurrent reclaim of the source pages: write() returns -EFAULT and a
> retry of the same buffer succeeds, so the same mechanism can explain the
> reported CIFS regression.
>
> Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> drop the folio, reduce the chunk size if allowed, fault the source pages
> back in on the next iteration and retry the loop.  Only return -EFAULT
> if the source pages cannot be faulted in.
>
> At the minimum chunk size, retries continue until the source pages stay
> resident or the task is interrupted.  Each retry passes through
> balance_dirty_pages_ratelimited_flags(); when that does not return an
> error, cond_resched() allows the task to reschedule.  Signals are checked
> after acquiring the folio.  A genuinely unreadable source still returns
> -EFAULT at the loop-top prefault when no bytes were written, and partial
> progress is returned as a short write.  On the same base kernel with this
> patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> the invalid-buffer, resident-buffer, fsync and readback controls passing.
>
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>
> Roman, could you please test this patch against your original CIFS
> reproducer? I reproduced the same failure mode on 9p, but have not yet
> confirmed the fix with your CIFS workload.
>
>  fs/netfs/buffered_write.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad3..cab03444b9d5 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>                         break;
>
>                 cond_resched();
> +               continue;
> +
> +copy_failed:
> +               /*
> +                * The source pages can be reclaimed after the fault-in above,
> +                * e.g. under memory pressure, in which case the atomic copy
> +                * above can return zero.  Drop the folio, fault the source back
> +                * in on the next iteration and retry instead of returning
> +                * -EFAULT.
> +                */
> +               folio_unlock(folio);
> +               if (max_chunk > PAGE_SIZE)
> +                       max_chunk /= 2;
> +               goto retry;
>         } while (iov_iter_count(iter));
>
>  out:
> @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>         _leave(" = %zd [%zd]", written, ret);
>         return written ? written : ret;
>
> -copy_failed:
> -       ret = -EFAULT;
>  error_folio_unlock:
>         folio_unlock(folio);
>         folio_put(folio);
> --
> 2.43.0
>
