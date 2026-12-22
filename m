Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950156;
	b=VePRWnCVd86dga89tPQciaGZ22AmcgChidS4rf+50oXRYMy5xNY2nKljUKr5FfWd/PwL
	 xY35TTxh40HDzvwrpyqrZEl2ODuAXTCVnGEc2YVcLOMqhBfY+Ye06drHBAOsF3O1UDhIK
	 Vhs46UBbDpQ+C3joGoGdk4uYzAlevXowmTZOGwo1Nb2NC3zrEQgphLFW+Scxpo/8v7xTE
	 io4Oq9rAvzXhwoG7go8mzDsUI3h+hHtk0mp3DMqaWHwul8/IUk4VL+4N40U52q80BAGWr
	 /3+zsI4K08UYCw9qkN92h31fCk/fSsy2m2yYI+rYwQs3CL0Sym5d+aVr8i8ImZnkX4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
	b=2Xmmzrl7fQP9GOrtiHZuYvxbC4KgRvPFD0YmDhp1GU+tQ2kka+11yXpAdq6+fE2MH2KJ
	 n0t93jiTmLarjmvGQpwf2GISyqrJJNy0IHRi0pWkPuSNGkjh5XiUpYPTbqa62DpWTfnDC
	 ihc+mqdBV3NeykDAnJ4cRKfhuwHxOgU7Ikt1eOFiGj0yY1/860SiI7qtNpeZ6ysBpVn/N
	 mYBGo2fJzBBaVnOuXBCvWseXaGcB8sYFxBmYTMC+7oiYn+881JJoM8jxiUTov6vP6WmZa
	 MvnNU3nFSUC8IbiwF+K0TGiBZaOkd4+TqynJFL7ncu4AUQtpNYji5zIK+9xETyanEcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5uUGhjo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D312A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D312A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5uUGhjo
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680b9ae988fso917183d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:35:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950155; cv=none;
        d=google.com; s=arc-20260327;
        b=HRBeoOMFU8WPJo/t+cXqYxBGgBrqggLfAT/PX9CRaAK8acDkazbbHY/md1uufrq3D5
         TOB1eFnsnF76htvRCfOYYsJ0kwMjAUVKIkTVOMXumpun3I8wITJHk4Zypo+oqv0X1Mr5
         RkFgJyFvLRfYO60yu0P7XSBEQepXxNmJ4R1FaojKJmd+VXU607EsED6l4hjRsHqlZ6y9
         GvSuOgwZc/k+owQB0A1X8DXKUVSMLTPcJqtchxoOU7SUN/pqmhjUjABhaMpwbr6MQbdm
         qQvz0KCweQbQSrM5ombpr8UhC2xFk1s6tGrH0I/BLW+kRsDHqCd+3ja/XdWA9MeW5aaL
         5f/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
        fh=sAGDvxWBwj5MndNbYLgS9BiH2GWVG7ULWLhlzVBMdHs=;
        b=ddfvEyENgNOMJxzfHepxh+k+gjOlY8zCJg4QujH2UfHevb4HpG0tOkFDJzVK2IV26F
         PPhsBC0lj/26CSGDqg5wl9BPtSJ2cwzv3OxoGVDXQuoBDBlwutL0xo0BB84fzvQCWSbN
         MrtcIL5JEFmDxZh4u1IGYuKggopQOqeNREPlr680liI2sVcB3ye9g/cNhZtdoQDS3Wi9
         LCUtq13SLG6HXqPK3AYE725lNITAS9kwy66cQzaksbPzSh9eeBkp5t+aMi8H0caTaLUF
         OheXvdksr95tOuw0myPdWWVklI3owvxABitH8TxcYFbyxv1BdSwoiA3lPjY3fsQHDhXt
         bh0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950155; x=1798554955; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
        b=H5uUGhjocDV4hGQao3wmV5lcVT6J1qw49jPWQrp3NaO6V7mhFz9QIXREPUTscprE3t
         1Rvd9DC8Sp3u/Hx3o7EWwCifgWMrFFVUcipZqD8GUgpRmAVluJU35iust0623q3q1o9d
         o2ZY75VOB6DZaVAO9xRmscU9M0Fhkg9YyEgGA3qSyr0J8kDdauqGeQA/zqxQsZr1SJpH
         BIK9WzOjBonN8Cd0QJ/8ExX6UJR/+HLR+gwRnDcHEjK3CxPdHL85zLJ133TdNIA58IN/
         GG4NJbc6Gzx5C+Dxc4m1AwOCBCvXA1cL9wiYwxrBLWF57hKQQcSAwJEULeldUYAd7OnZ
         xCtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950155; x=1798554955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
        b=nTkG1nBEIfEB0FgjWK4XuI62SBFgoy78Q5WidaKR9tEH8sWJ9NpZ8VpWMFXLwef2OR
         0P/vUGHIOzSinAYCBUkLQoAYF3zGAoJWeov8Nuhgsuqop3BBrxmjXlOD75wt4kuQItqV
         3iSifAKkdp9fQ5C59UWpAjzUzPCQlxZg1PEA+DLDdRfIbjZzwM1W5aavh0/cylhk6dZT
         7Fgv0hwnzCMxcXFp5elKdpEaLa14he/FdFOyQ5jd5UddIirVuu67EAr2g25/z+mm9+7w
         cyYSSffOaee5YW5Honp/h+4szRKidwsJLEZJUPoQgsN72gxKYn7PiMU7fJdyQxMT1Kmr
         V/Qw==
X-Forwarded-Encrypted: i=1; AL+hErGOsN7/xnL+dTu85vD3/t2yrHk+3LpyUNfOVWnHFnSUWW1FsYcQDKuOXX5DQTmIuVJt0bw11AecezogW0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT9Uufg9FKcVx0yOmXzmg4TXR6e3XItZr23Bhfu3dvWkosKeHp
	h0/sWoDfNvnJQl1Hn4+nFRsjgrf+mrpHnarxC2cIKU8YYOIeMJ8unoW0nlS14zqsodlS0/zQ4DM
	5Gj0FKuz+tvi6WsW7cDK0+JBBoIDF314=
X-Gm-Gg: AZFdTZf++TWPyuj5Uwc0hKewYZBUSqIMNd55rHh7qg8grz1tgu39fDhrplWOdyhGWlF
	F8y5Ke95ct6hsLOWdMb5k9N1hW+UV98JkPlzTM50CuAzKIauRFV6KKVswkpiiekURSj3ggKOLmY
	bphvELrSyCJjiYjzI3Gukt2Sms1cQnuht2i1vf+4ZNotSm6+CwDtAl3BeSFdRDxRmGwoR4SH83A
	oI4LnRm4C5E/1BGvakY3c9h/YyKjDojbud1toM5UtXK/82C0v8me9ns/nA/rp41jgCn6eekNfae
	4Uevrgp6JmXwqOhP5meSSKnbQK2rL3eqktsWlldN+hCSIE/OC6hB4lMMe/yzKQMzoAvJPbX8U+0
	CIsl1BPggeYzwsLqsMbJdaFDszgIcYJx3V2JdPFu0rM/HZWqnve3Z2kXg38yrlolTOk3uDSpLKR
	TPyQ==
X-Received: by 2002:a05:690e:d43:b0:680:95af:5315 with SMTP id
 956f58d0204a3-6820e9a5314mr528575d50.1.1797950154706; Tue, 22 Dec 2026
 06:35:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220125633.6117-1-davemadmaxxx@gmail.com> <179786785070.2732184.17591369342771788082.b4-review@b4>
In-Reply-To: <179786785070.2732184.17591369342771788082.b4-review@b4>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 11:37:02 -0300
X-Gm-Features: Aa3M54qG8CeyHE_re4-vUqg49bNsrSenUFNflEvWWLuArhROgRh2-yh_7_yRO-g
Message-ID: <CADy8qZh8yV47zE0RY5NMET_nBdNcc15E5bn2Y3Z5PQPGVSjBeA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on error
To: rppt@kernel.org
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, 
	coiby.xu@gmail.com, akpm@linux-foundation.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mike,

Thank you for the explanation and for taking the time to review the patch.

I'm relatively new to contributing to the Linux kernel, and since this
code handles sensitive cryptographic key material, I'd prefer to leave
the implementation of the final fix to someone more familiar with this
subsystem.

I'd be happy with a Reported-by tag:

Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Thanks again for your feedback and for helping me better understand
the subsystem.

Best regards,
David


On Mon, 21 Dec 2026 17:44:10 +0200, Mike Rapoport <rppt@kernel.org> wrote:
> Hi,
>
> > In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
> > (which points to the global keys_header) is freed, but keys_header is
> > not reset to NULL. This leaves a dangling pointer that can trigger a
> > double-free on a subsequent build_keys_header() call.
> >
> > If is_dm_key_reused was enabled when kexec_add_buffer() fails, resetting
> > keys_header to NULL without also clearing is_dm_key_reused would cause
> > the next kexec_file_load() to skip build_keys_header() and pass a NULL
> > kbuf.buffer to kexec_add_buffer().
> >
> > Additionally, in build_keys_header(), returning early when a key lacks a
> > description or when read_key_from_user_keyring() fails leaks the newly
> > allocated, partially populated keys_header.
> >
> > Use kfree_sensitive() to wipe plaintext dm-crypt key material before
> > freeing keys_header, clear keys_header to NULL on both error paths, and
> > reset is_dm_key_reused to false when kexec_add_buffer() fails.
> >
> > Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > ---
> > Changes in v2:
> > - Reset is_dm_key_reused to false when clearing keys_header on
> > kexec_add_buffer() failure to avoid passing a NULL buffer on the next
> > kexec_file_load() (Sashiko AI review).
> > - Use kfree_sensitive() instead of kvfree() to clear plaintext dm-crypt
> > key material on the error paths (Sashiko AI review).
> > - Clarify commit message regarding kexec_crash_image and the reuse path
> > (Sashiko AI review).
> >
> > Found by static analysis; compile-tested only.
> >
> > kernel/crash_dump_dm_crypt.c | 14 +++++++++++---
> > 1 file changed, 11 insertions(+), 3 deletions(-)
> >
> > diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
> > index c685497cd470e..bc40fa69bd885 100644
> > --- a/kernel/crash_dump_dm_crypt.c
> > +++ b/kernel/crash_dump_dm_crypt.c
> > @@ -388,7 +388,8 @@ static int build_keys_header(void)
> >
> > if (!key->description) {
> > pr_warn("No key description for key %s\n", item->ci_name);
> > - return -EINVAL;
> > + r = -EINVAL;
> > + goto err_free;
> > }
> >
> > strscpy(keys_header->keys[i].key_desc, key->description,
> > @@ -397,13 +398,18 @@ static int build_keys_header(void)
> > if (r != 0) {
> > kexec_dprintk("Failed to read key %s\n",
> > keys_header->keys[i].key_desc);
> > - return r;
> > + goto err_free;
> > }
> > i++;
> > kexec_dprintk("Found key: %s\n", item->ci_name);
> > }
> >
> > return 0;
> > +
> > +err_free:
> > + kfree_sensitive(keys_header);
> > + keys_header = NULL;
> > + return r;
>
> This does not fix a leak. keys_header is a global that is not lost on
> return. The next build_keys_header() call frees it, and with reuse
> disabled the partially filled header is never used. Freeing it here is
> only hygiene, because it removes the plaintext keys that were already
> copied. The commit message should not call it a leak fix, and this
> hunk does not belong in a stable fix.
>
> > }
> >
> > int crash_load_dm_crypt_keys(struct kimage *image)
> > @@ -441,7 +447,9 @@ int crash_load_dm_crypt_keys(struct kimage *image)
> > r = kexec_add_buffer(&kbuf);
> > if (r) {
> > pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
> > - kvfree((void *)kbuf.buffer);
> > + kfree_sensitive(keys_header);
> > + keys_header = NULL;
> > + is_dm_key_reused = false;
>
> This replaces the use-after-free with silently dropping the reused keys.
> reuse is used to reload the crash kernel after CPU or memory hotplug
> without reading the keys from the user keyring again.
> kexec_file_load() has already freed the old kexec_crash_image at this
> point, so after a failure any further write to reuse fails with -EINVAL.
> The keys copied from reserved memory are lost, and the next load falls
> back to build_keys_header(). That fails unless the logon keys are still
> in the keyring.
>
> If you leave keys_header alone here, retrying the load with reuse still
> set works with the keys already in memory, and without reuse the next
> build_keys_header() frees it as it does today.
>
> Also, if you want to wipe the key material, the place to do that is the
> kvfree() at the top of build_keys_header(), which runs on every reload.
> Changing only the error paths is inconsistent.
>
> --
> Sincerely yours,
> Mike.
