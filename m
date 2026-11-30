Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066393;
	b=EoXoRvRnQzx3HzMAonnZUrAKyBstc9fBy6K0MUIlMYcfVgOzY0y/xvXWSN9nRjKOaS2b
	 bgiqpAUbhRBZWb+vBkbLeIcFw2BOvsD4ppE/Z3SxDINeCbWEfcMbTFJm2zfF0eTPt4nLt
	 ik6zWVeLCdhOQt6YbzVcsea4Bz1SMAuSEYdP04Zlm/kq29NNZesHrKnTiiCr7jr1/b4ls
	 /L1AKcRSKFosRWQtdPG9kVp7nfKKC/aEzohocjgtTVwdfQf3+yyIoXIC8eT2DynNnJcmt
	 wIhFgrYwVoFeTFRMqpucixeRg6VKhuKIqPplKy8IC4obevqWli72iy8z4Xk2BB54/Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
	b=scoQxtFbsKfje+DAJiMoZEAIJFTkWVSfhHv06KbGfjnJR8IaPx6FuLi3cXE+kxvEZe5y
	 ms8FtIJuJGoHajdxerxMq/Z86nWSEYKaQcb8esyc1zXgVV5DfcqgLncCown1GHllkPZbh
	 mIpdIxkpAg8OKZ0Hrs9yYgyZG0MQbNuYbovv0KBe2eMFHpjHfW8wNUsahR2ymVhkUGf6D
	 9PR84J5/iOemif911YcA3xpGAdhjeQFe1T0MxVRT+ee/7b+Bryjg/kCMs10VhygVUznhS
	 k15EUw/R6WIHcKb+onK/7uQYJpIwWqS3EUTuH3oy96gh8YURAhOph0x6Q6n4NUnbDkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smgn+Ks0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97870606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97870606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smgn+Ks0
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so5347080b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066392; cv=none;
        d=google.com; s=arc-20260327;
        b=ZGTyRWSgDrYAN+wqXYJhnWCCQ4ORlCOKR3t6UAdIaqo8VQR/N84UM1bqpDBdwf4XNs
         DAoAdHcokvALsD5rQHWSUeAFQ6b59MEjUIckD1YnmXJ96vMazujfbusKX+tnI9oj/aZS
         +Q+aO0q9j9vgLMOd1Xrg83bSj6SJfylK13mAw1xXEaJIoDVsP9xFUND28Cpg0WZmA0S5
         Vs7lwtiPmaQ9sUjD2iXbyhtfYsNYxpMytwFCDV72lWXFvjZjU/jppj6VeVAde7eubYlG
         liEiraDDSXE2/o9urlunJ1nxNtxjlJjXHeROr+3o+cL8pTSkPhrQC2crh2IO75LfeREH
         3/yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        fh=ZAT+DH+L9azjWXjThD9IL5394uGIT7jDn9bvd8iX5cI=;
        b=gSQTP9bmfgd8cjNo2eUn/kwZAkaDHRGuzoZ9WQUCumLu9SxjoMqJxPgEyqnmZQ1M1e
         +tWl13nzLXB7LS/TXngifIh2m9NcEmx71ib8QO9gaksjHvRzR47J2asBI0RotFgdS6oh
         qk7ULizCCPqimR0/9/t11z8anTW5Vt/EN2iJ+zW9dkRTIqJrk4HwQkPFL7MXQb2JurDr
         d9Ljsxqy3zIxUbrbTysvkDFC3+b19CApLVw/zxzloYbCqw5Uf4kdJ2OlcW2ycNxFlyGc
         XIVYbpIRx0IrMVPQlnWGE+lATFCKf2hIcQM8MGGbmueuIr08m5YWfIhmP4rouF8gdra2
         8NRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066392; x=1796671192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        b=Smgn+Ks0Un+F/fg5c7TgJ0iIfjbUJokGBKNrS+RFTDDKsUk8J9I8KeFg+4j4LGU970
         2VcR21Vst2Y5egF1oi/tKcvSyejyFiQ/GhU8gXn/RzFSkQNww73cjmv9ylF3z5Utk2t2
         O4mdMYC5fnhO9l3JT6Wam87MwWcNLtXgBCRjIrhN/LpcfSwsf4pqpwa14y2G5OURlHBH
         zkkTWF16ZqWUKA0wNp8Fwv77VudTpv7nyhhwkOLSi3uWAHAlKUsaVwZsXY4mlm0Mn3tU
         ahybzCzygOfvPdI3LJdSw/LRJBg3OeYTo+dvLkTuTL5U6XztJtXno2TNngvwgKs3nxGI
         SRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066392; x=1796671192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        b=Za6PxPL5A5c2OcbPfnwCg+EH8lm//piZvbKPgD5DJbHwwD7V/JbgRqDUNvw9pFGx3C
         fjU5nK5all0KbdW+vDsV+E83ijf7NBczRcSvW1zkip8Vo3scNemRxK12bp3twUt/dtjB
         X+YiA9JUoQOrX3N3GngKGlgoGbF988v559UAh6y/LJq//4s8UY5OWT+tAgsSQLR/y6J0
         sjZOJX6iMt4gM2EkWuvSoRYaDw5YBGxxlEUGX80Kstd2HRIvOaGPALfg3CDntnKeUVho
         5VeVLOg+On4yU/X+eLyVj6HZX8Hrcf4k45uE0fMq9GFYFFAv3cDgO2vENMcOExl1UjSx
         27lg==
X-Forwarded-Encrypted: i=1; AL+hErGyjfIrj7DpYTvvDkZaF4mdbWz3Bq769/h+jXUtuzNMoBFgsRR/MSEOwhqk1Q8eMzGE3iFoo+2QON73Jv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z85dzwcwAs9+lWOaIVjGOXIrRnE+tGKPEedgQ7/9vAFuil1otaK
	PA/A6biP1Ts6jqBpogJy6zYvh+HILuDWC6Dtie4aY6km4yOzpbAGam8cqlT3uf3j0r/5nm+oZq3
	B/PiFW+CGwRFOSMAOcXvz4zrRb2UhYq8Z84NoIYM6fg==
X-Gm-Gg: AZFdTZfTIuAnVwDUpNSvLKE4hMxDDlXmNPyhwrTNwMCuYE5uF/zKJSn/8oX23IWHA8o
	Ukr9Anu4VHZpQLBE8DNyBJZnP4EwP/FLY9iJSxluShUm0KCVs6EQJEWxGV73xMAjR7YHPxl4A12
	ZYjG9iFvHnznZC/RukVX//7K2SM7dZEX0WmNl+u4cLk6dbeD4wcFr7tqWjW2PXVkRmZmyWfd6ON
	aeI8uqUnROuxys9VkKxSXv4k0hQoIbT6g99+9AuTyVfmWRl42T8Sgi95qeKGELvMsaMRiGYhRjL
	nK5T2RM2ykVFaWaLan6UIRrVBhS5ukGSoz2x9xqnrtb3nQc04ijCYShlx4DfeGzxz4dP8XWUKu2
	H+DU/LWrelexgLgd0zz4WNNOEquUM3uiQvzrJ2lrab7NWsgrQgOgXjbq7A/UNc1YPs+67ZL+mVt
	BC5Js2kzOrf/ivUxgNqNXJAAU6K0qKRbaBkO9E
X-Received: by 2002:a05:6a00:ad05:b0:8c4:dd9f:1060 with SMTP id
 d2e1a72fcca58-8c87daf38aemr33851441b3a.54.1796066391800; Mon, 30 Nov 2026
 11:19:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795572890.git.kyuwoncho18@gmail.com> <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
In-Reply-To: <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 14:19:39 -0500
X-Gm-Features: Aa3M54rPWa_QsBDozUoJ7e2kQ1v8-QtDrAstZQSgegyRXZFWLJBTh86bp5lmlBI
Message-ID: <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
Subject: Re: [PATCH net v4 1/1] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:36=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com> =
wrote:
>
> sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
> If either fails, sctp_cmd_interpreter() stops there, but the association
> stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> chunk that the peer wants authenticated, such as the ABORT built by
> close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
>
>   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113=
)
>   Write of size 4 at addr 0000000000000018
>   Call Trace:
>    sctp_auth_shkey_hold (net/sctp/auth.c:113)
>    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
>    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
>    sctp_close (net/sctp/socket.c:1564)
>
> Process the INIT-ACK and set up the association key directly in
> sctp_sf_do_5_1C_ack(), and abort the association with
> sctp_stop_t1_and_abort() if either step fails, as is done when the
> INIT-ACK fails verification. This also aborts when sctp_process_init()
> rejects a peer that is ASCONF capable but not AUTH capable, which used
> to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
>
> Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index fd9f94c12d42..206fa0b6cd4b 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -605,9 +605,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net=
 *net,
>
>         if (!sctp_process_init((struct sctp_association *)asoc, chunk,
>                                sctp_source(chunk), initchunk, GFP_ATOMIC)=
) {
> -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> -               return SCTP_DISPOSITION_CONSUME;
> +               if (err_chunk)
> +                       sctp_chunk_free(err_chunk);
> +               return sctp_stop_t1_and_abort(net, commands,
> +                                             SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> +                                             asoc, chunk->transport);
>         }
>
>         /* SCTP-AUTH: generate the association shared keys so that
> @@ -615,9 +617,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net=
 *net,
>          */
>         if (sctp_auth_asoc_init_active_key((struct sctp_association *)aso=
c,
>                                            GFP_ATOMIC)) {
> -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> -               return SCTP_DISPOSITION_CONSUME;
> +               if (err_chunk)
> +                       sctp_chunk_free(err_chunk);
> +               return sctp_stop_t1_and_abort(net, commands,
> +                                             SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> +                                             asoc, chunk->transport);
>         }
>
>         /* Reset init error count upon receipt of INIT-ACK.  */
> --
> 2.43.0
>

Interesting, I don't see this patch show up in the Clashiko review:

https://netdev-ai.bots.linux.dev/sashiko/

Maybe you should review the 0/1 cover and repost?

Thanks.
