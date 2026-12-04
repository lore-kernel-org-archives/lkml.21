Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381913;
	b=j5vxIihyu6gtWjENi7GHjTMr/gr5h/LV7IPnuLpYjK0wtFIHi+HCQENLxSTDgNzSOiNr
	 A/wkWHaMxlGyW+zuJb0fAKChViSskxeheXDVskvBD2hR8jgqphINZis2XxZAEUVa+ykZ9
	 143oHRGNlk7sM9zxtNWJRXzqWU75k8/6NTzAhg+fHYwVHIKOeGSIFGydtKt991bLpRgSG
	 3dexVJMWYOew2+DgcuxWQcBCaOAeXc3FU1FNcXCjmW/giPI0N++xVAxh9IbrbcgXWXDEj
	 3mFV5kj309SvcjMW+gFPu0KJ2RO228bz6kk2W00Zt4A9SibdRil9feVYnwSMSb4d2AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
	b=05Z7wJZrpuDK9DHNu8h0AqHN5cQeow4+ETWs4SxMAWKGnN/9vfU/fu0wbQLpFsT6ldb2
	 cBDXz9yi9ZNM6zzSlVr04scOVFeR8KXcTJpqvDY/alNOIBTTxtqx1JYZZdFr9o+CQbpis
	 5pIyi3vWqnLQ0jT9oPjonku6GUv9tyWDse2e8wRGBprAgxBSWPdT4gLUSlT0n4Y0hd6Jf
	 A2d9Ij//CTAj6LpVYd0n1NHbQLb+9VOtOqAKAxed29yOmXASzKixha1nM2euMedEAD402
	 DxdT9DHZGzFUMml4V47IGR5vPMMdx30t9wbmsOMBMhszkSnqT3lQBasMOy2QLAuqjZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=CWDGR9z6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1B0606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=CWDGR9z6
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so687523f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381912; cv=none;
        d=google.com; s=arc-20260327;
        b=nB8o4LNoSfhFFhCYp3xDgHbhBWc0BnJmND8JOUvvbrw3Fqt3h7FI1Cm5pNYCLl+A45
         LAfWPKCUHDl/baxC21HXrI4kd3FMyggSeqZxKrgMFnzEsVTMiHaNQncFDA4951hBrM/8
         6eLd7UAaGQgimLVgdUIwM+kH10lkdyfyUVPxtSolBmipyniYRJbv5Yn3jeJdRYNqL2in
         L0ZrltPY37Yk0okBUVTActp/IY5Qrx55n0dX+EElJk7dAOopQgLS7y+ckrkYy92tqrXG
         seO+F1c40d6NDIsJCUJOIYWpGdfOMeutBIuDnLC07JVa66H7wlKn+G3l1hcGpSCQd58M
         aVTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        fh=6SjwTTT/RJAcs65pmPxy75bSK1SF6V9cWJjXFh3pzZ0=;
        b=EckVnk92+FSsZhsWP8c3NX80x1aFO7pq4l/J9eCwnJy2m5uzUNKtlrK0qo7413rAre
         mWs2ZuVzc/BeU9jOPWYXfMddNMn0enCD/lYwy5+6F0q59zlG2829L63KpOKV+4UgRedi
         Qf9SN5HpNb1ephyEKjVrSXv77wQh7jZpvLGDbWq7m1b/GCCt6QIgsrXr46X1efy74Hs/
         ozyeBEax56uJYymO9q/7XDeK2XS464Q7hdRpXbtDhocW1F3Ky10BUR+5pKP8yAkoI5IQ
         PyiUgroZ81kXwGP0kLYjZEy8nCA45aR4/90014SzXYMqqkxPGKdPn5PX07mNd3x2nukt
         pfLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796381912; x=1796986712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        b=CWDGR9z6FTVbrrYOcJ5ULlTjI2QZW4jHOxpRpHEA3iCbCVoorcb8npjgtmeKpldSaE
         Q5YFixOpmDwtsldercKuDeEkVIuuaW9yM1O1HbWHx3TbIbudoOL5nVH73yO8txrD9JwW
         GLIB7SFkJdNLumT3e8yKXgxUj5v7cc9YZ7lr+EgnEacrc1wp17Ixz0jEFLFiT9Ll+dzt
         ajg0EY+QtxVzpyxwvPOV4sU/ihmXG55E00GPeOVrqWes83EEeBhGt0w8AYR4zgQSWoZ+
         yB7kXdhxMY2tfjMimt8IiEHADpGDA+UPtB04JThE4etzYORoiBDJzn5nWVe8tOSksqab
         RvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381912; x=1796986712;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        b=hvSALNSBKdDfXeNy30CMrbJ9WAinM9sf0PLg6unz0Dkfjf2KeDR+wLDGExeSfUQaA3
         wBoFAKB7prBYTqdZsrnIIQYYq89MMFeDATMtWsqd+5sL7a4i0qd889ri+VxP4IP7z3ui
         A/QIyh1t1xwsrdcpwqQy364dS2UvyrxlairIa1pZak+FE5E/Q/nCD8JZBtyUY/2fkow8
         xZa2c3T86We4tJzUzA8ybLMFHgEmiOxUC0miLCkvZhPNugCmOc5XWvX5oD1+3Pqam5Em
         Gn+Dq5nVXVetYE4JZBr0TSpGwT4/XjJMUzi6Q3DtsaZuh0BhsEAyQ+Pq4rvsHPFHntBV
         AVog==
X-Forwarded-Encrypted: i=1; AL+hErE5HGGMtmYtpNrilsYdvyNqH5vQOMmj4xiLxCoHSXKxnGjMCO5PKYjgr8e5v5gjtZfVv0WmRKk4ly16MHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Vtzl1Sxktwz9lP9t4GvmMtEGQzg80h8nl6hKL5K0trx/zvJBA
	patqr6FHYAo6JxYncdgmJYC9K1z60ydH5XnornR1gf88fAJhY+lIXSmATSfGTww50IY2pYzwXw1
	IMwffbew905/Er0YeRs5hF6olvT6IKjnM5NSYo6lITw==
X-Gm-Gg: AZFdTZdjMOtykFhGvauBuWzsOq3BVF7EzLISwlj+dHVksNDlxHIGkNB/DesJleoLgaB
	Cd5o1QA9rcNKOHSJ60RgV6ejofQDliV3UaGODeJJL0dEVdj06aNHjPs25KfhZS1u05KiJYh8/j7
	gkJc8YV4qRdojPG1mHqLwiqkWg4WYIG6CEqRVVuln1ZUtOoMPwNr0lT3Af1xQu/FA9t3CXBTkM4
	tgq0jYq1lGtHIM3GadFLjCqJTOEL+1oYva9BjCNzYAMEhVSMlIPdtteKLIEwbzWdfZrDRAyXcyS
	Hl//NIVRkxt9FBEWxiGu/u1Mt93EeRu85ht2x86MmwW5gyxwGjGjVx3aXqE4abjvfkS24jjCwIk
	z7p2AvkzX7IqwSkoTz4FEKOBDPEBG2bZRhwcEy/cOJaJ0IRtRyhms5L0yhZfDUankkJYNOSNsjE
	MS+pt0FLP8moJ0Shyl+r4+pW7df/Rjkn39Epc/ocJbWHw4PEmU68T3rvg4Fmo4WZXBeSvjei3nk
	Ntl
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id
 ffacd0b85a97d-4d1eae45707mr3357678f8f.49.1796381911249; Fri, 04 Dec 2026
 02:58:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-2-anup.patel@oss.qualcomm.com> <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
In-Reply-To: <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 4 Dec 2026 16:28:19 +0530
X-Gm-Features: Aa3M54rXgUk0Yl6jBsyPAT2fZy1gPuxeqnpB0FdDUzKQEnGcOYsBn6O3M5sWXLI
Message-ID: <CAAhSdy3sKA2RE=4i0TQWUvK6iqQBizUmTVE3YF30RvbW9skmgg@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to arch/riscv
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:17=E2=80=AFAM Amirreza Zarrabi
<amirreza.zarrabi@oss.qualcomm.com> wrote:
>
> Hi Anup,
>
> On 11/16/2026 3:00 PM, Anup Patel wrote:
> > +int sbi_mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
> > +                                 void *tx, unsigned long tx_len,
> > +                                 void *rx, unsigned long max_rx_len,
> > +                                 unsigned long *rx_len)
> > +{
> > +     struct mpxy_local *mpxy =3D this_cpu_ptr(&mpxy_local);
> > +     unsigned long rx_bytes;
> > +     struct sbiret sret;
> > +
> > +     if (!mpxy->shmem_active)
> > +             return -ENODEV;
> > +     if (!tx && tx_len)
> > +             return -EINVAL;
> > +
> > +     get_cpu();
> > +
> > +     /* Message protocols allowed to have no data in messages */
> > +     if (tx_len)
> > +             memcpy(mpxy->shmem, tx, tx_len);
>
> Before this patch, both send helpers were private to the mailbox driver.
> Their caller, mpxy_mbox_send_rpmi_data(), checks request_len against
> mchan->max_xfer_len. That limit is the smaller of the MPXY shared-memory
> size and the channel's maximum message length.
>
> Now that callers can use these helpers directly, should not both helpers
> check tx_len against mpxy_shmem_size before the memcpy()?

I agree. Since, both sbi_mpxy_send_message_with_resp() and
sbi_mpxy_send_message_without_resp() are copying Tx data to
MPXY shared memory, we should check tx_lex against the MPXY
shared memory size.

I will update in the next revision.

Regards,
Anup
