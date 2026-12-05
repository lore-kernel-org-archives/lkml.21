Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476155;
	b=1JQbHEdUhz3nzB4jc8GRHGN7mzkea/MiRNUWZWP+ZMBBvx66Qbg9DJ+2SNKZc0DYbBi1
	 6iwR4MQmWplcy5RcutZ1chiXQU1rjwvR0u8n1k8Ptvucf7wfwp4GOsNsb0S82LI6lcJZe
	 gm1cpNxv6RAC1AQ8D1SPawUG6W7VHRKtqOFFCATb0OEryyMp4YFIP9eY941TU5ibg183B
	 sK9d4XluSRZwFgJE4XQDizrNrHwlb9/K8cevNO1eCzHvHgpucm7+1Jh2X9JWx1rPCpIVq
	 b+YrSePurAzSBh2tV37Zc56ttd6PgpKRj/mRFN6iiWXrNAEWKEpqQRol492jLCCbfeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
	b=it/pYyCUtmnBwa+VUHZZ0kXoPoS1N4DJzHgiGgFZjKdKCtYU1KAQDe62S9aikrtEXjSo
	 WVSSlVdTADlBBGckjrftMCjWyCkUphDGy9wR9oZb4GqM3kwMbspDFoUx/9mOPx2lF849A
	 bN/GPz6hL5jFn/mbiWgU93UeDrkRCH+dEuHQQByR2aZd7ZduYdPYyhAQEwIiHH+ZP18By
	 qdQv/VKMny7yGh2JHnZJewdyIdyKxkfs5bNmUmh6nsbrCeRIGDoQhFmcRdptFKVvdOhr5
	 my5dWqVIzljboa8El6NXLh81vhj9xTrDWm6cAuGd8U2KeJgHSF1DkIuM/Kh+Zc0AkkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ta2nassI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FC7606A338
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FC7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ta2nassI
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2640172a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:09:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476152; cv=none;
        d=google.com; s=arc-20260327;
        b=cksaT8XbbqK1CGAG55DKDzyhqHG04BzmLCE07ayZqHUr6u6UIaTtR1wTN5+dq/7Ni/
         9j4Nw35x3w7dFNZhcVnbLdy8/9vj0kIGNKDPRHM2WdlXl8zqSb7ddIGlJjNvBZqYwdMp
         2rFqxf8d7eSN/FVAZPAEno9NMzG/pvwymMV/6vMLlj9QANcpgXHa5yArbaxhFd72jgEH
         69o+6YXGAUQr5UCRHW1TGF+1UblTc6X6SpCKn5TViYOGOjkWAOdOQHyp3Ul8Wp8aIPkD
         18A1mcAOMIFBiMVNcEwhTu4q3sAuUTV1th+euooM9GBPEs5bSguS3fPIPbuSSjl7qDcn
         /S7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        fh=cbxs3I4Gm/xseIQnT30p/Enp9S3UFRW5FSCRC2rxA8c=;
        b=EMDz398MaAJogAc4igJSZun0rbJryN1KKat8KnvFAnikDtvsun8W31DwDGQNO0eGRy
         jnf6WwMHfpPD+vlSPOVPFgEFsGFDeiXFBzmWOu8WgVcgQnPEpVmVqsZByhADVNDbmfId
         oQyIxrWEvwe2oBYj9VN3c4IsjSMzRCn31XSEsFTVQZoVRISmFF102I8IB6+sExGx1SQX
         bFYSC7dvdr7m3Gcb2WWgoailaT6AQMI3zc/QhlCXDQO4KlncytU1bY8kGwc53HE9+rRz
         d+BqlIDGUcPJKATw5nzuQZbDhXteHF3rzwBGPwE2dPJawhBnEAHflEYbOJvYKJ/y4oSH
         9RsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796476152; x=1797080952; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        b=Ta2nassIEdi7HnTaSzJTFdkais7EhO3XHBoxdKUi4EbiXEsyIDTldB2XiQZFLExMaN
         TixOsv6WtjVJ4QqrlTk8Rz16Gj10NgKnvyuY5oITnJrSCloRm/7a1taTaSH/xhc4ESfE
         2vysi9JkN9BjdF/Y8ZwC7p8BCyGXa16Y4wdoUPlTORGhsmgRaDoc5jMT6qi7zKSIuYlJ
         SIu5MsnMz0pMz+xIprjziPmLsoOHDMYrro2xdCt1fODyH6xrer2+PITkpGcHL6Y15btU
         ZYQJ3Coce74w1roObR3nBLN5jxYmdPPhY5KLYiqOLGOjOAlZFLc0ybnZoBS8AH+QLtiQ
         vHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476152; x=1797080952;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        b=KcC0Zb0GGxDSUzLapcbwIPvyCVVHM/SFcOqSwr6TmYXbjYuT0F+PNjTggufE9peCiE
         9ZgM2EEOEO1vr60VceXf3PdLr6t2K2o8JgfKIQehHqpINzivRZgrkr3MXMhtGnhNzmmi
         HratT8u0KT62xBY0ZtD4ONJjvKi5i0kME8rW4sPempBdnPPDglXrUDZu7uavdfUjtQwR
         GDetOiho/VIZu6kTgOzyYqpWrbSyD3g4kUHJW0BpxtBg3eaIXoh/gRCbGaP1b4mfi+9a
         /wfHZL02RTqMBfTPjveVhJAM8ylfZKX08q55Pf8vdSsXVLhgsfD94QgOi99VF4YXOFpe
         wOoA==
X-Forwarded-Encrypted: i=1; AL+hErHVIJTw4R/+Wkcwye/cHmgre0kZcJECBmVX4U948bAT89Xqpde31mbv4BhtueyF+kqyeyH4/uLAZbsAuL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqykMz1KCqcg3ePJ/f9D9qMYnk2JVbFT87sZ5toKWQY2v1nXtE
	QzpIzLQKBB0phm81qywGYtTEfwCWc8FC2mhXZAAnFBX7tGbEWAa4hyO0TBZVu2YFW/bXLPcu8V0
	EW0GapLjc3JUKf8mjyKgCudVFiSTBbm1AErvHprayJxbbuDYIduUCkN1gyw==
X-Gm-Gg: AZFdTZcif68iaGqStMoyRtmQ5KXsZo0N7t7NCWEbl8gWT/uyjsRBFK93jpOqjzlEeKa
	gx8TWAUkIuh+s2csERuSM/abmzBsKC2BI0r98bj6sgBgJzyyCGFwMowJkLu3o4cbbz9MM6v/S6U
	hNLfvNW5eNmW7hVPQ6kJ5UTitf0tK6+dIr8BGWaYHX9qghzgVCXP+5cjV3LZsyDu+QtyttfkEDr
	Xfmwlk0zEzHZWN1fXE2hrEPUNGU8mPv/6pC3WcpRLXSNaruVnFZe9hShz++lpZiP9YgiWlD2cUZ
	1dB+cO9aSL1fibAcAYy07etmw356CsrFf7ysybxGWSjL8exDssEideiusmCEA7FhDf7mnVR2UH/
	mrz7XWhL3t7tfzLLZGtie6A2PGqqGEaCV9tC2CqPaLPQxbiHKYCsUZbP0U23vhb6y7EgDxHaBMp
	5va76BA6TXfk0q4nKcQY7Mnqd4D5s=
X-Received: by 2002:a05:6402:5111:b0:6bc:4863:570f with SMTP id
 4fb4d7f45d1cf-6bcc1641c61mr3696996a12.11.1796476152513; Sat, 05 Dec 2026
 05:09:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204184500.1685696-1-praneethb2002@gmail.com>
In-Reply-To: <20261204184500.1685696-1-praneethb2002@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 5 Dec 2026 14:09:00 +0100
X-Gm-Features: Aa3M54pql7fw_85xoE7PdzqwLyxtR5nmxcokJRgGAyfPFdFdbIErHWOA2LNOmlI
Message-ID: <CAOJNxR+e2NMFHTGL_WgHDqqQwddHai1=XkURtr0O5=Z0UdoSGw@mail.gmail.com>
Subject: Re: [PATCH] ceph: Hold s_mutex while waking up session caps in check_new_map()
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Max Kellermann <max.kellermann@ionos.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Praneeth,

Good catch.

The fix looks right, and I could reproduce the problem.  The changelog
could say how the race happens, though, since check_new_map() holds
mdsc->mutex across wake_up_session_caps() and handle_session() takes
mdsc->mutex before s_mutex.  The window is the unlock/relock above it:
a session message for the same MDS passes its mdsc->mutex section while
check_new_map() has dropped mdsc->mutex, waits for s_mutex, and gets it
when check_new_map() releases s_mutex right before the wakeup.  Only
ceph_trim_caps() (RECALL_STATE), RENEWCAPS/FORCE_RO wakeups and debugfs
can race this way; CLOSE, forced umount and send_mds_reconnect() take
mdsc->mutex again before iterating.

Tested on testing (3f90412e989c), KASAN + lockdep, vstart, with msleep()
injection to open the window:

- one active MDS, failover + "cache drop": base leaves s_cap_iterator
  NULL after the trim runs inside the wakeup; patched serializes them.
- two active ranks, a dir with caps from both: base hits
  "kernel BUG at mds_client.c:2011!" (BUG_ON(cap->session != session))
  in wake_up_session_caps() <- check_new_map(), after trim_caps_cb()
  removed the cap the wakeup was on; patched is clean.  A single MDS
  cannot crash this way: trim only removes a cap directly when another
  MDS also issued caps on the inode.
- patched, no injection: fsstress + 10 failovers with cache drops, no
  lockdep/KASAN/hung-task reports.

Nit: "ceph: hold s_mutex ..." (lowercase).

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo

On Fri, 4 Dec 2026 at 19:45, Praneeth Balasubramanian
<praneethb2002@gmail.com> wrote:
>
> ceph_iterate_session_caps() says that the caller must hold the session
> s_mutex. The iterator drops s_cap_lock around each callback and records
> the current cap in session->s_cap_iterator, a single slot.
> __ceph_remove_cap() leaves that cap on the list so that the iterator
> can finish removing it. This only works if one iteration runs at a
> time. Every other caller holds s_mutex: remove_session_caps(),
> ceph_trim_caps(), send_mds_reconnect(), handle_session() for
> RENEWCAPS and FORCE_RO, and the debugfs caps file.
>
> check_new_map() drops s_mutex right after ceph_kick_flushing_caps() and
> then calls wake_up_session_caps(s, RECONNECT). Session messages for the
> same MDS are handled on its connection under s_mutex and can run at the
> same time, for example CEPH_SESSION_RECALL_STATE, which trims caps with
> ceph_trim_caps(). The second iteration overwrites s_cap_iterator and
> clears it when it ends, so the cap that the first iteration is working
> on loses its protection. If that cap is removed and put in the meantime,
> the first iteration then follows the list pointers of a cap that was
> already put.
>
> Move the mutex_unlock() below wake_up_session_caps(). The session is
> locked before mdsc->mutex here, which is the usual order, and
> wake_up_session_cb() takes neither lock.
>
> The missing lock was found by a static check that turns the locking rule
> in a function's comment into a Clang context-analysis requirement on its
> callers.
>
> Fixes: 0dc2570fab22 ("ceph: reset requested max_size after mds reconnect")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
>
> Notes:
>     This was found by a compiler-based check, part of research at UCSB SecLab.
>     The locking rule stated in the kernel-doc comment of the called function
>     was turned into a Clang context-analysis requirement (__must_hold) on that
>     function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
>     caller. An LLM was used only to turn the comment into a machine-readable
>     rule; the report itself comes from the compiler. The patch and changelog
>     were drafted with Claude Opus 5.5. I reviewed the patch and take
>     responsibility for it.
>
>     Testing: builds without new warnings with W=1 (x86_64, clang 23,
>     allmodconfig). Not runtime-tested, and I have not observed the race
>     myself.
>
>  fs/ceph/mds_client.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
> index 3791fc627714..61fc8bb826df 100644
> --- a/fs/ceph/mds_client.c
> +++ b/fs/ceph/mds_client.c
> @@ -6005,8 +6005,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
>                         mutex_lock(&mdsc->mutex);
>                         ceph_put_mds_session(s);
>                         ceph_kick_flushing_caps(mdsc, s);
> -                       mutex_unlock(&s->s_mutex);
>                         wake_up_session_caps(s, RECONNECT);
> +                       mutex_unlock(&s->s_mutex);
>                 }
>         }
>
> --
> 2.25.1
>
