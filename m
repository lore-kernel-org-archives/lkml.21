Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796345711;
	b=mIwhNVbm6MZSORSRPJ4opAVnecFVvcwBtMtEYBIYmIxT67PSvDcx5xiiZEDfiBi11saP
	 t8PIyuQ07s0lMOdxsszJckWMBSsXNGjWjOthbpiORlZRw+eh8ZNyeuIfP8xHglwuKu727
	 frE6RJsa+8x6A+0jM9vNPwhRY5jWm6SycqQ7CX1RAyhXrPrBgTJ0m+be7AcSh5EAu5PeX
	 36huqgv7GZYjZa+W6kQSBcKsq3tOFjxuTLU0IqUkvYq9zOCj03vlCsCCu3c5Pik4Vi5KH
	 LT7/GvyBuswHdlhc3p4QgmimT3MQRNHNSWmXp7C4SDr7Sms/rNUCvaFyjd+F/ZlNjwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
	b=izdXFEp9uUkqd7rf/cxGsFxgpetkTAR8JwmZXTRTTUwF/P/tX+85YRcxfjJz6jLtAE7w
	 1WyxTxdyPGheSqJ9kRz0k6l30BdL0jkdsq8Bp2fDfFCQ6CXKeX3cjo1E74wnS5FpTfLAz
	 nyjqTVhHMGupWnL3tYx7DWYBODWL2FO57AHWszXmnkPGKm8sRGkbMYa/+LcXAKuD0d3aD
	 +DyVa81zEVcnYzkHiuAIf8HK4pkWDJKWYSGe0EOExmYsnHwnS8OLAHReDXp/+iUMXlmb1
	 2G85B+MxvbfmlU5sUDHZ6L4lDz7CsXhJnwe3CLV0qD005uNlSKmsh5aIKBfxBIaXMQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H+Rj7LJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F180606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F180606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H+Rj7LJf
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so283611566b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:55:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796345708; cv=none;
        d=google.com; s=arc-20260327;
        b=NKa4xFjGAvdl/baRMkzqhrxc8RiK0QKv4646h2xi2JX/L8yDDpGmpMZQ6h0SMNLXHJ
         1ORHFuFKUuaE7eOji1QqcO3xc6uuD6TzH8je/iLwTACWtDZnGYNUnFENcfQwWfqprZ71
         1aigmS+LkWt0SqQcwmHgnLMjiWZFrViyP8TuzuVGkNq8SJXMysGHTMJaouKP8Ki767ua
         T9QM0DJZ7PGDot0ayKCHx1bAJiqMjqGJAzTzR40bNdjfg1VdqAIZk3sP7fNXwZ4M/Iju
         zxEIoqZEsbW70RXzEFDLP1SwAD7J2y9r+zD3FbSHffkoiB9kPBSEh8SKJRhVbemxRl5D
         hCBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
        fh=nYzJctCEG0Afkvczs1scX/G3dvfa/yGsOe1MgG0E7Vo=;
        b=pV/cZWjCTRQkB9Zsuvyz/S8GSVEoD1HF58KUKVrGkJghinleLvdYg/Bv2puUnaSAmn
         94E1s1EqOo3el94rf8gN3sMNNfjLI8P2KMP5sS9O/Uf4Mdu12XGvwSfHF1UfpwW8yMXR
         q4UXQeNbFWS3AvkIZmFJ6kKQ9BjABkIYcE233a7phD6dE9QjC7WlEBMgRZUMc4nirb06
         db4Qncj/01Dx0e2D5/HOkD5J4ybfxiGmjuch4fYkFBY+K5lNBqlrXresZZJKtT0bkhFr
         wuwNAxuOD/OQCfEy/fVlsjEmETZedRZI6wftr9z5EYNmV5YD8yP+sGHe+vhIk86NHV+d
         Y+OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796345708; x=1796950508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
        b=H+Rj7LJfTvNsy+LbDVqjFPDNrJpSAvUvAJbKEFiX0UIYViYtMvlCaBykP4vlUjwqc3
         GV90CxsEeILRJ4483Mwia76VUv0jdVea5CdAe9dDO0CsOPePPBpaD9QBhTHXu+8ee29q
         0gfxjQDdQC3pOMuEOIKUgUP9975jRah2reQMeCGcArQ9jjFjEKtFHdF7hue2F4ge1w/p
         lpXoaHiCn7Oqo2mvl6R9R22BSuYr2+4EoH1jreVby4EpOwIcnjdOeBrs1M4Aq/OMjSZv
         ZHRigG94gDMXrU4dpElvX2jx4BycmEOp1fgIbBP9GVejFxU+9YRxqCY5m48QN/Vc8NUv
         9l2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345708; x=1796950508;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
        b=alM6PU40G8NFt/XSRwDqxNWu1a2HI8v6393RhdSr6jJKDo6a3iyjLQJgrwJfZ+fcis
         7l3sHCn38M60qlhnI9DJ0PlLeQKIAweAacu2KG0mVOpnKYqFlNy0u/Gw0SgpYxQL0/UE
         zdOyPJo6AR2bfNzEBG6bCbwLjIn/Pn4xguKZWzvymj5owjcUAhOdV9ze4S7fmOthbboe
         CCNtlMerTI0yJOh+NtQYIstaicwU1bn5CaXaYsAYwVQSSg2ddmgMdVZM7ruLkV/zc829
         bg6SpLpgXDFd4+gZ+YB3D77vqaH90w1dUR4ixYCZkGEkOhhoqjG+gHY1mTF7TwE9PjVY
         NCsw==
X-Forwarded-Encrypted: i=1; AL+hErEAhgut+KVM735wU0zRbwLmiJFano9uYtV2ecrHJ2JZZ+AdXJX7T9M12+T7fQ49sm1ezjiuUCMtpbbKF4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LJK9knJnnVpbwGoDKb4YW/GghopN0DCGesquEeFQ//VnvToPK
	ZrKBnN1U1lN9RlnarGDZyrdFhZugzkzjHn9XcTnnrQsvgRwrPUErLfRk1bPBMBftRHxi1M7Suro
	3TqMzhLUKhcpQwWbA0ClBYUnLQp4mA5arMS1BBRXPtg==
X-Gm-Gg: AZFdTZcTIP5UefGEmTzLuljXx7mQkL9Nn7tAC4YDA7TSYki56aAPjCXwiUi18MGXPI6
	MAZoNONxsIqqKMioWJ7dTmwthHoIuzbGKZAAe/gj14Jc6KjGC+0BTYX1i6bWMwuIUS/HXRcVBfV
	F+duqFuJOv7cKbOBfVxR32YRgJkRvy4vMIaLDzbsaKhR3DYNY0GLhUwinzMxke9HePiNBHaoDHu
	L61qR1xcfgaX2b1wu3DlUBUMGH95VnRr+dYwpJchgwiHkT1wC3uuN0zTrGEU2leUMsUw3hnFSOm
	1dESvizSKmCZAl/WIPl8P4vHjadMo5S8c01PtqVTnFIxXLrLVJtPKmE67s3b7JVNHF29Ik43cl2
	DEHzxyXExiEfgdQH+krJcj3JocWVMd2+uV6oVlQ6GAY8wsyIVI603PaloPTx5SdkdBrHBdQW0b9
	bR2ltDwH7ju4ioZ8uxHPuLslcWlfBXrOShgmoCO2EiW8RCUQQZhw==
X-Received: by 2002:a17:907:9c06:b0:c51:37e6:e036 with SMTP id
 a640c23a62f3a-c526237666emr19357666b.16.1796345708352; Thu, 03 Dec 2026
 16:55:08 -0800 (PST)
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
In-Reply-To: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 4 Dec 2026 01:54:57 +0100
X-Gm-Features: Aa3M54qPju02ISVMr_FLb3dSLtGixsHesVdeIaOu3dC1eSOcoAJSsLRQ3s83RHg
Message-ID: <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com>
Subject: Re: [PATCH] libceph: reject secure mode without a session key
To: james@jamessawyer.co.uk
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

Thanks for your great work.

I tested this on top of ceph-client testing in a KASAN
VM with a fake msgr2 monitor.  The unpatched client oopses in
gcm_crypt() as described; with the patch, crc, secure and prefer-crc
clients all fail with "con_mode 2 without a session key", with no WARN
or KASAN report.  rbd I/O against a real cluster, with cephx in every
ms_mode and with auth none, behaves the same as before.

While an equivalent fix was already reported to security@kernel.org by
Georgi Steffenhagen earlier, as part of a larger series that is still being
handled there.  That series also covers the case your notes leave out,
a con_mode the client did not offer.

Thanks,
Xiubo


On Thu, 3 Dec 2026 at 22:11, James Sawyer via B4 Relay
<devnull+james.jamessawyer.co.uk@kernel.org> wrote:
>
> From: James Sawyer <james@jamessawyer.co.uk>
>
> process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
> passes it to setup_crypto(). With auth_none there is no session key and
> no connection secret, and setup_crypto() only warns if the peer chose
> secure mode anyway:
>
>         if (!session_key_len) {
>                 WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
>                 WARN_ON(con_secret_len);
>                 return 0;  /* auth_none */
>         }
>
> The connection then carries on in secure mode with no AEAD transform.
> The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done()
> prepares straight away, dereferences the NULL gcm_req:
>
>         WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x290 [libceph]
>         BUG: kernel NULL pointer dereference, address: 0000000000000030
>         Oops: 0002 [#1] SMP PTI
>         RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
>          prepare_head_secure_small+0x8b/0xd0 [libceph]
>          __prepare_control+0xdb/0x1a0 [libceph]
>          process_auth_done+0x2d5/0x3d0 [libceph]
>
> This was reproduced on 7.0 with a monitor that answers a keyless client
> (name=admin, no secret) with AUTH_DONE and con_mode = SECURE. The client
> crashes whether it asked for ms_mode=secure or ms_mode=crc, because
> nothing checks the mode the peer picked against the ones the client
> offered. A client with a cephx key is not affected: it offers only cephx
> and refuses to be steered to another protocol.
>
> Make the condition the WARN_ONs describe an error, so that the
> connection fails instead.
>
> This is a different path from the one closed by the fix for
> CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
> error). With auth_none the handler succeeds, so that fix does not apply,
> and the crash above was reproduced on a kernel that already has it.
>
> The problem was found, reproduced and fixed with the help of an AI
> coding assistant (Claude). The reproducer, a fake msgr2 monitor in
> Python, and the before/after tests ran on the author's lab machines:
> stock 7.0.0-43 oopses, and with this patch the connection is refused with
> "con_mode 2 without a session key". Built with W=1 on 7.4-rc1 with no
> warnings; checkpatch clean.
>
> Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
> A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
> with con_mode = SECURE, and setup_crypto() only warns and carries on
> with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
> on 7.0 with a fake monitor, for both ms_mode=crc and ms_mode=secure
> clients. Clients with a cephx key are not affected.
>
> Notes for reviewers:
> - This is not the path fixed for CVE-2026-22992; that fix is present
>   in the kernel that crashed.
> - With the patch, the client re-handshakes about 400 times a second
>   while hunting after the rejection. Stock libceph does the same for its
>   existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
>   handshakes over the same window), so the lack of backoff predates this
>   change.
> - The client could also reject a con_mode it did not offer. That is
>   left out here.
> ---
>  net/ceph/messenger_v2.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
> index b323b61e7023..85132360a2c4 100644
> --- a/net/ceph/messenger_v2.c
> +++ b/net/ceph/messenger_v2.c
> @@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *con,
>         }
>
>         if (!session_key_len) {
> -               WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> -               WARN_ON(con_secret_len);
> +               /*
> +                * auth_none yields no session key and no connection secret,
> +                * so there is nothing to set up secure mode with.  The peer
> +                * picks con_mode, so reject anything but crc mode here.
> +                */
> +               if (con->v2.con_mode != CEPH_CON_MODE_CRC || con_secret_len) {
> +                       pr_err("con_mode %d without a session key\n",
> +                              con->v2.con_mode);
> +                       return -EINVAL;
> +               }
>                 return 0;  /* auth_none */
>         }
>
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48
>
> Best regards,
> --
> James Sawyer <james@jamessawyer.co.uk>
>
>
