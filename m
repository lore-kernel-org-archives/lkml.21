Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260530;
	b=Qgo1OyKMOGAOVsNqaicfGdpJq2Z7pYmkzIFQaE871XS5fT9OhqeMYSTI6BcqE/c///JG
	 iD4Eyi5O2/mD0uP4sYs4w/AJePgBQ66YZWNX8dmUIa1Ae/9aw5wXopHoE/Yuxqoi42qPb
	 4aj5bBasB+Zhg1/hXZootMPFUSbmrlbd3uWwIJJicLHBpqbWTVnamiPOdmUUtGvYiqki1
	 UUA0Vx+Otev2jrPuRp88kRX6F2MKgQOXOpPRfpCxJ90vt9eoKD2issxmC7mdyq9JZKgEY
	 oUcx3UeIKcIsIfB20fZyrDlaGKGIyswx1J9cGkC2isZtTp0I727MFrKZBEF0fLAyN5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
	b=mNK7aujQado6F7dkXv82oP7yIZ/xpoNRoCZZa/JRpkNVpMvaXHfYLx9PFJcGbygCJo2J
	 5ScYJtAl6eWMLLFgI9CVdx/HpvdAdrMGBXXfb090xB7Tu7z51fDedpg0OBhDaMFYlYYNv
	 so8LgA3IFtVnwbFXuFTLWMMpAP91jt+yJr8quyFaj6aQGkRLXtPOX6T9pchp+QgvyLxgS
	 a8w+FIL+4BSQrj0bfUKTk7D2ILhGdYRYwYHo87Px+xMbVzTmN6/OiOH9t3lIlAo85ct96
	 UISH4Kl7fhICiEMy7D4fghNqO9wqnC1HXczfDadeaPuIWMooVgr3P8R1euAOI1J6Hug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CfaDJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA604606A6A7
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA604606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CfaDJL
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4fb5d96b3so1484917b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260529; cv=none;
        d=google.com; s=arc-20260327;
        b=qq2ld1Fztz5mBrgc/LVqqSlA8W89+CSoc0oguhZi2isxGc6TSO3c9UNWxUwPPkljfF
         GQHgiK/6pLCLkvclLKSUvVZJZyp/qdUelZNeScBmOoxVxsmRnOf/bYjgzZ0aXt+rtKHm
         XLHjEOEVG3QHp+fQ5T0AWo8dV+C6HW8P04xMlDQFoDlRCV25bU8hVMpth2R/SIt5r/id
         Xht7/ybCap9G+1yDPUTd0+weZjr+QBw6Jz2kTYQSW3Rs5D5BxBBS7kG4KvHT6VQYu9ak
         JNcJfbuDe3lbvgXwDlParvlAaYPcvQqpanJCQt4PAnzgWk5sOgWjmqMMB8v7aqE2fpbz
         yKZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
        fh=thhHgJmRPUlqLyAKUk1RR1bxdZRn0rqLsGTpP4l8pmo=;
        b=FK87owPDJcZLahOs7XR3op7scU1ZeO2YCtu6ULqvgToomBjhbFC+tNTKIJwYqT8+hQ
         LI9ORX0XcVUhcdAqf1NbtGfHU6hx2xMALSa5BRCe2qiXBauuz84wZs/wM9ACKtOYVnPi
         uh20ipff83GOTMZlpV8Yeldvr+mDOrzOpwsERG3/BXzwx22Y2KjmtPx5wAEjlTNovMd4
         p/sBcXSLu7oVhlpvLI0CRCCSgz/pCYp/40WSinqLrbpwlsCnP+Ddn2Nj0VyVvaAzF1q5
         kDEnIYem4RmYK3Qp4AsUDfpzj1aGqhYSpjkfZJWhMzKrAI/gQKxcU8eZxZDKktPg8gXv
         AQqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260529; x=1797865329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
        b=Z0CfaDJLIJSQCL4ZoOblbd93y6ShKmnmsR1+gHtkZXI7iWJqXTD/sB3cHJP7UykUpK
         cQqf5SxnWXr8ROau2rHTn87TNuf1PyTRB8txZfoDFkYFBcWt7Dv7fIIMBpfAJF82r0nF
         fxAR3XWqOgdQCzrn6xbJBy/4hFe2IKI3rqV66l3MSyFLDCILv8OhxZY3l7herbckp34b
         Y35H7Yk3N4VRCIeVosl482VxRKymTJL9VAHK4MhaQOUeLTworXNHIaQsaHSAQLVSrG8T
         sWazzoLPUloQaRRpv0OZ7OIvPJW4reMSLndXKI2otDuprhdvuqgKwt/cuPVtuZgtPBx9
         h5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260529; x=1797865329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJjsui/igxqCFUx2yqNxJDFrrSelIeBrG9xrsqQBzjY=;
        b=XznNIh8gf2ubt11jSBYOoM5Z6dwDWd375dYabm/Sn3wbIhgYzqDc3crbt0Q85WxsxM
         smb1iFC989uJyXyprpmyT1wR4vOh/U2NhS6QLFAAgl9ft+LxJNp3X/5caGjLrPhQ+ROD
         2FEcvQvc+DQpLEKMsodTsyVXTslNNSxmKc+KlZXeoyGfnq+QMWxiMFx0LQfGQZBOakqz
         AY44Jswh1X/UdtYw7clUoJI6iCyHXK4mg6s1ccN5qts33DuAnU30aHbQMLpa3nwhWcTa
         aHozFEoI4bOr6AeipuALDmkcUnO2c7d0m1yhecISA7H4l+CrgVU0D9/c3d07AUHjBkK1
         akUA==
X-Forwarded-Encrypted: i=1; AL+hErEo2arahYVN/BkfbrimnUWbWFyDQd/jxjxyGhnuU/XT0Dx02No7Hvowi78AhQ/Mxi5Su/TvvZMSIhDaJJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh26KZJdkcF6NlPKZGuX430d4F+7kmp/RnCwqlLRzGjcpVFHLM
	WYimArOkG+dequUWPV/g6wljag0hrzyefn7l3aUMoIb1Irag/ZOxBikvVMy4P1FLbQqX/6YhfYm
	dahdErnvbpBrz9lOhGfuWMFtPinb5KomQ9A==
X-Gm-Gg: AZFdTZfhfOgekS3ASDzsoVimtQTybB8mkGvs6dvJymE1g/TfX6Ha+zF6R0+4UhBdvfx
	G3a+d7r5V6GIDn3ovL8r/cPOPpcjqkcaD7aFrDNqQ0cZgjdhukXLu4haKs7gK4CcI8Gi3ZuylDQ
	DbRP/OA8OfxoL6rx8MIIFMj6KH7+x2oaFT5P2KvgyarpWO41FWMrdBWDvcQZnpj4lVfQK+vxUpm
	IffqhGlUuhvLeTARdH1G7lngZQ6gk1Q2ml6mFb5pxMduL3EqYTQF/sC+oLFpzh6IjDCuibw4AeG
	RBM/lOgUfaTn8IN6Xui12jqf3IFPlm4WoV0h78LWZC1B3hsfe7de0SgvrrmlqSLgvcjL52mm5sP
	TtFnPktgiuxJYrEitbDmr8YUF+716pbmI6bRWlTB5UE0rQ9W78uyRabW1aXliCyQPVhivbV28GX
	KFFL6hGncN+x8HlN0AFvQmCKuB4PVtP2ihw+SoZ2vb0gZb1QVJpzSr8D6rFDI=
X-Received: by 2002:a05:690c:370a:b0:8b7:31e9:68cf with SMTP id
 00721157ae682-8b7a0c9e74dmr1048027b3.28.1797260527531; Mon, 14 Dec 2026
 07:02:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
In-Reply-To: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 14 Dec 2026 10:01:55 -0500
X-Gm-Features: Aa3M54q937GJARaIOulGbJfdt7ksPYsWBbF4pxAcsNpQj3Zt6H_e4byFTve2tZs
Message-ID: <CABBYNZK2FUK3hg7CPjYjzcSeXHs18_D-cYpsqMLxhf7HUg0qzA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: hci_sync: skip LE Set Default PHY if only 1M
 is supported
To: =?UTF-8?B?xYF1a2FzeiBMZWJpZWR6acWEc2tp?= <kernel@lvkasz.us>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukasz,

On Fri, Dec 11, 2026 at 10:58=E2=80=AFPM =C5=81ukasz Lebiedzi=C5=84ski <ker=
nel@lvkasz.us> wrote:
>
> hci_le_set_default_phy_sync() sends LE Set Default PHY whenever the
> controller lists the command as supported, even if the controller has
> neither the LE 2M nor the LE Coded PHY. All it could set then is 1M,
> which already is the default.
>
> The BCM4345C5 on the Samsung Galaxy A6 lists the command as supported
> but rejects it with Invalid HCI Command Parameters (0x12), even for a
> plain 1M request (all_phys 0x00, tx_phys 0x01, rx_phys 0x01). Its LE
> features are ff 00 00 08 00 00 00 00, so there is no 2M and no Coded
> PHY. The init fails with -EINVAL as soon as the controller is
> configured, and the controller is closed.
>
> If the controller has neither the 2M nor the Coded PHY, skip the command
> the same way it is already skipped when the controller does not list it
> as supported.
>
> Verified on a Samsung Galaxy A6 (BCM4345C5) running v7.4-rc6: hci0 stays
> powered with a configured address, and scanning finds both BR/EDR and LE
> devices.
>
> Signed-off-by: =C5=81ukasz Lebiedzi=C5=84ski <kernel@lvkasz.us>
> ---
> This came up while bringing up the Samsung Galaxy A6 (Exynos7870) on
> mainline. Without it the BCM4345C5 controller fails to initialize, so
> hci0 is closed and scanning does not work.
>
> HDT is configured by a separate init step and is not touched by this
> change.
> ---
>  net/bluetooth/hci_sync.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> index ece4d8e44713..cc0abfc6a3d8 100644
> --- a/net/bluetooth/hci_sync.c
> +++ b/net/bluetooth/hci_sync.c
> @@ -5739,9 +5739,11 @@ static int hci_le_set_default_phy_sync(struct hci_=
dev *hdev)
>  {
>         struct hci_cp_le_set_default_phy cp;
>
> -       if (!(hdev->commands[35] & 0x20)) {
> -               /* If the command is not supported it means only 1M PHY i=
s
> -                * supported.
> +       if (!(hdev->commands[35] & 0x20) ||
> +           !(le_2m_capable(hdev) || le_coded_capable(hdev))) {

This needs to check hdt PHY as well.

> +               /* If the command is not supported, or neither 2M nor Cod=
ed PHY
> +                * is, it means only 1M PHY is supported and there is not=
hing
> +                * to set.
>                  */
>                 hdev->le_tx_def_phys =3D HCI_LE_SET_PHY_1M;
>                 hdev->le_rx_def_phys =3D HCI_LE_SET_PHY_1M;
>
> ---
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
> change-id: 20261212-bt-phy-fix-7a8310192157
>
> Best regards,
> --
> =C5=81ukasz Lebiedzi=C5=84ski <kernel@lvkasz.us>
>


--=20
Luiz Augusto von Dentz
