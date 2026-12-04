Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382641;
	b=ZhWzoWfsyCAnbN/RAluB/PViFM40mwUdtyKn237SXMpyeLsSfL6+FYHUrrqrlsb6HLJv
	 CI3SYRtEFKC/rkxhIORWHiYMiDcY2J2hZtirXzNuDvYmYzhFf4WQBIK6hqtcZ7asqwUtj
	 j9ZxCqfEZs+pY++CMc6NKi2ACpYpogVXyvwOVSqFW7YdWq7tTNN3hc5A21O+AWIbM+HOD
	 rAP6AABZfPDetvVrKVSVZxwLj40YtrnCw4iknh6AX4JfH7bE0sgrMLvuqKHcAI1pCDou7
	 c+zOQ9+cfQuZIGFU6/amYnQSf53chKNXQQ0cG8m+GypXVL1xohJOQMWDx0/larpLoOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
	b=U1gAdkw2hPEIkCjxwtcr6vGzcryG/U415eBYodZVxcftAPrEfkXXtnDnEGheIKfLZiGa
	 cP8Y/nHZ0lvXlg/JGDWoioCn8jreF2OfZIi766QJA+s9YclXLLpCJh7l2fbkVxk1o0ZQx
	 oL5RE5/Jljznf62rQF3kHBLmoepzTKo1WKK+g3VBeyVmI9MvC8TpGmjDrT5P7LjEmDDXM
	 KK2rGqFlEPsbu0K92FrjRLAHPRn5sL+QOdqzG5XyA2j15qVKzL+iQzDfmIZA0I+rJoUEx
	 Jbayjx3Xb8J8TxP9x305jtGcTh8R9X0GokUwNPLEvMk5oAiFQeTpHt3O1hPYIYUu07A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IbgNoRRn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0836B606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0836B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IbgNoRRn
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a192844so120939266b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382639; cv=none;
        d=google.com; s=arc-20260327;
        b=e9AMJxizx2dNDWCUFFTQFjUrbZ3hrvis1EvizBMDaHw6g29Z/R2VT0tTkm7kBulFbD
         MF11Xqv9gZZizloBxZxhPQhalk3IfoUyv1V0dqtpSPGoGTVZFhbtoDeOebxbXUYmisiX
         qBINdM6LCuov6F1dR8dP+9laJ/EkXL93S2gW6Tm4mZih/ODhax604lFHchSHLNdqbHUf
         XpdUPTCkmRwxgA3ENQB4uoVBktja+vd+NXS1u1+7sS1uyDjveIBN/BUbSpjzfI4zbIlD
         LFAWUAyDRrFgezkRi4jJc+RyHgNIM68FRgc7A84Z3E4Ls74k6zurjOLg67a0ly6OQP10
         dwFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        fh=JUIoK1+dDrTIe5ARMv9tcQCdNRuSwfCwbDW9GxM+Fnw=;
        b=VJlLQU5T4r4fGuapzJePuYx9229++IAE5HBniz1ga6QChwyZKINnnsoMGNtmunM6oj
         eUsYmsiKjD45fODOKu5GY50Vm86VsH5pIJ37KQxTmrZr//X3oRoOS8TekegGbPFWs59b
         u39WoXnYr/R5UGEGDAVF6eXfuJ0zjiWDsKGO/ZQyr/YVMiL9rZn9imOpdGuteQdVpiVr
         AzU2fNVnLcnu0fb0S8PM2hT4b12pzilCO7ApBisdaRnyihk0+rWuF0nzmH/8V8IVCq4O
         Gyd5H9UYZLzaalADRlI8R8BtMDcdGKAlVdAUoEBedF+UA31jvZuIe5lEn6New6jUPt3I
         GLLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796382639; x=1796987439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        b=IbgNoRRnSlVt4SAAN/xDjZbvNTRuF4rM3d+LEz5ohykPFQHL4ApiEhczg0qpUYUyYc
         /uWpn8qV/uDpKgq+lrPDrrxvzmQvCGHcjv0i/VpgYlqADCNEaZONqwRogRKCXzCIVn0j
         h0ZPq2yOIZZAavpkzk0wYxYaJ26FISRXj6LoCHQ7YSIPiOc+1k36GONHxCFLGdLhl0DW
         /rVmzC+kfH+bn9534VwqEBOs0e9Z/wtB1DSswTXgKh+bhmb/3TPSHEyW5TAZaUWrENEz
         MnnzhlMVN6n7pNgIwK7yNVK2yT0JzZNi2lMsr4PlBAUWzpYKS/xLKbnoLvG9+XlpK8ry
         SIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382639; x=1796987439;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        b=OSXOemAN++lawYjXTB6Prn6mu9qDGDQ/0n6DtxNqd+aiP7JCdYtcgrveo84qK0mG5V
         BTCchebsJL1NRRwk0i+tuJGXnegvgfpNx4pnWCPEAEU8Q4y7MHu4/XEUrLZN7Hy0M1gD
         DffUMUZX6lKESUSDdSyQvIvRhlWoiiG9favnjvHceM5WIBSPByyFHZmbOvQJSbJWNeXb
         plP3KeFNsmeLmUhv3cebwpQaMKyDLDFQx1/oXBO+ukdNLLqGy0rGcCcIfHwJUy97eoO9
         m1webUR++XDFaLYkh53y8R80GUkUvCyutqFrcunjACLj4HLCA8RUKInzWiess0dBRsNw
         7kYg==
X-Forwarded-Encrypted: i=1; AL+hErGVexsuEFjUUG7azNzkFHhPVrIbbH3HA8rH7mzsfEOfjXPOE0BxPnx9i7iKB+cGyTiKxAKl3nJg0elQNXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lf/fGh7I3u/VWH0Hj9wFPCM24ssbGMDxaEEz5vq81+7ahmzD0
	ZZFoSpZyesIh0RYZK/4UEshoCvvsYQlqpYikU/i+m8BH40hsNvI1iazclCpTw47MRP82HRrKd4e
	nDDkg5ubma3jQX64NQZNb7lgu5QX/cUk5NnqxAIW6nw==
X-Gm-Gg: AZFdTZc9voUtk0C4kt2RUFWOoT3+VCxEWpalb6sEjw0z3XRt5jI1Hkq6mVlxAGA4xyx
	9T83s+hnQBrgY3shC+sJ+M6MoyD1cEqqIEN2v/WWK+Mz2CTwz/VLahOmqPE95sOyUDQRsnSkr3N
	o9C6j7M4TqbUcrUuNC6stHVlZldFVToM7Q7DdEFmZvSEyPieC4mPX9tRXAUmY5dQGSUusClOFW1
	20M3b9JTKUl9c45OJHjxPci/dYZBwExAne59vKDVvLoyuGr/6sH+dHEfkWhsx2uNVnVBepqEPMg
	RWVIH6u71Gq91AZH5zi3lR8wnjvHNCe4ATkC3lRj2J6o104ZwwECCcGC/TeAeoMHfG/YIOXmpPe
	KreKUkwMkVeb5xbZp0HotpHxM2TUI+6/+AgdZ8AnQ6NARPHqfvEO7sjDyuF2f/Urh3SeFkKKjT+
	5TOQ/kzo9TITyfX+ThJw7yVX3fgYo=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c52624b80b2mr114451566b.23.1796382639203; Fri, 04 Dec 2026
 03:10:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk>
 <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com> <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
In-Reply-To: <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 4 Dec 2026 12:10:27 +0100
X-Gm-Features: Aa3M54rTtWsglYQBS606JfC3IEYrVKBdase3gUfC4Ydi2JGBkeSQ0vBWlJMVBVU
Message-ID: <CAOJNxRJshMe6tJOqbiFS9O8nXV+XDakcB-x-vb-3B=pdjpYV5g@mail.gmail.com>
Subject: Re: [PATCH] libceph: reject secure mode without a session key
To: James Sawyer <jamessawyer@protonmail.com>
Cc: james@jamessawyer.co.uk, Ilya Dryomov <idryomov@gmail.com>, 
	Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

No worries. I think you are not in that mail list.

Thanks,
Xiubo

On Fri, 4 Dec 2026 at 12:07, James Sawyer <jamessawyer@protonmail.com> wrote:
>
> Hi Xiubo,
>
> Thanks for testing it, and for telling me.
>
> I did not know about Georgi's report. Please drop my patch in favour of his series; I will not send a v2.
>
> James
>
> On Friday, 4 December 2026 at 12:55 AM, Xiubo Li <xiubo.li@clyso.com> wrote:
>
> > Hi James,
> >
> > Thanks for your great work.
> >
> > I tested this on top of ceph-client testing in a KASAN
> > VM with a fake msgr2 monitor.  The unpatched client oopses in
> > gcm_crypt() as described; with the patch, crc, secure and prefer-crc
> > clients all fail with "con_mode 2 without a session key", with no WARN
> > or KASAN report.  rbd I/O against a real cluster, with cephx in every
> > ms_mode and with auth none, behaves the same as before.
> >
> > While an equivalent fix was already reported to security@kernel.org by
> > Georgi Steffenhagen earlier, as part of a larger series that is still being
> > handled there.  That series also covers the case your notes leave out,
> > a con_mode the client did not offer.
> >
> > Thanks,
> > Xiubo
> >
> >
> > On Thu, 3 Dec 2026 at 22:11, James Sawyer via B4 Relay
> > <devnull+james.jamessawyer.co.uk@kernel.org> wrote:
> > >
> > > From: James Sawyer <james@jamessawyer.co.uk>
> > >
> > > process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
> > > passes it to setup_crypto(). With auth_none there is no session key and
> > > no connection secret, and setup_crypto() only warns if the peer chose
> > > secure mode anyway:
> > >
> > >         if (!session_key_len) {
> > >                 WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> > >                 WARN_ON(con_secret_len);
> > >                 return 0;  /* auth_none */
> > >         }
> > >
> > > The connection then carries on in secure mode with no AEAD transform.
> > > The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done()
> > > prepares straight away, dereferences the NULL gcm_req:
> > >
> > >         WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x290 [libceph]
> > >         BUG: kernel NULL pointer dereference, address: 0000000000000030
> > >         Oops: 0002 [#1] SMP PTI
> > >         RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
> > >          prepare_head_secure_small+0x8b/0xd0 [libceph]
> > >          __prepare_control+0xdb/0x1a0 [libceph]
> > >          process_auth_done+0x2d5/0x3d0 [libceph]
> > >
> > > This was reproduced on 7.0 with a monitor that answers a keyless client
> > > (name=admin, no secret) with AUTH_DONE and con_mode = SECURE. The client
> > > crashes whether it asked for ms_mode=secure or ms_mode=crc, because
> > > nothing checks the mode the peer picked against the ones the client
> > > offered. A client with a cephx key is not affected: it offers only cephx
> > > and refuses to be steered to another protocol.
> > >
> > > Make the condition the WARN_ONs describe an error, so that the
> > > connection fails instead.
> > >
> > > This is a different path from the one closed by the fix for
> > > CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
> > > error). With auth_none the handler succeeds, so that fix does not apply,
> > > and the crash above was reproduced on a kernel that already has it.
> > >
> > > The problem was found, reproduced and fixed with the help of an AI
> > > coding assistant (Claude). The reproducer, a fake msgr2 monitor in
> > > Python, and the before/after tests ran on the author's lab machines:
> > > stock 7.0.0-43 oopses, and with this patch the connection is refused with
> > > "con_mode 2 without a session key". Built with W=1 on 7.4-rc1 with no
> > > warnings; checkpatch clean.
> > >
> > > Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> > > ---
> > > A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
> > > with con_mode = SECURE, and setup_crypto() only warns and carries on
> > > with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
> > > on 7.0 with a fake monitor, for both ms_mode=crc and ms_mode=secure
> > > clients. Clients with a cephx key are not affected.
> > >
> > > Notes for reviewers:
> > > - This is not the path fixed for CVE-2026-22992; that fix is present
> > >   in the kernel that crashed.
> > > - With the patch, the client re-handshakes about 400 times a second
> > >   while hunting after the rejection. Stock libceph does the same for its
> > >   existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
> > >   handshakes over the same window), so the lack of backoff predates this
> > >   change.
> > > - The client could also reject a con_mode it did not offer. That is
> > >   left out here.
> > > ---
> > >  net/ceph/messenger_v2.c | 12 ++++++++++--
> > >  1 file changed, 10 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
> > > index b323b61e7023..85132360a2c4 100644
> > > --- a/net/ceph/messenger_v2.c
> > > +++ b/net/ceph/messenger_v2.c
> > > @@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *con,
> > >         }
> > >
> > >         if (!session_key_len) {
> > > -               WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> > > -               WARN_ON(con_secret_len);
> > > +               /*
> > > +                * auth_none yields no session key and no connection secret,
> > > +                * so there is nothing to set up secure mode with.  The peer
> > > +                * picks con_mode, so reject anything but crc mode here.
> > > +                */
> > > +               if (con->v2.con_mode != CEPH_CON_MODE_CRC || con_secret_len) {
> > > +                       pr_err("con_mode %d without a session key\n",
> > > +                              con->v2.con_mode);
> > > +                       return -EINVAL;
> > > +               }
> > >                 return 0;  /* auth_none */
> > >         }
> > >
> > >
> > > ---
> > > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > > change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48
> > >
> > > Best regards,
> > > --
> > > James Sawyer <james@jamessawyer.co.uk>
> > >
> > >
> >
