Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797210294;
	b=ndN/S4YQ63p9AMmW5bn1lFWDZ8KDJgaQKXWmpS7HOmT9p4R1C5EQTd0RHgd0WmbWh4P3
	 lnLegC9TlQaMOeIRjUOl+2jcNag9G4pYErPZOAFeMFmF2iJg3aX4FECA3zMHxUezwfBoH
	 A/uX6k6/1XFaubs7JvyoK8krKv2ASMk0IDx51A2rmye9mXiboPeWwx+qmnlweE8WSXXOb
	 6ZbQriCUUqW4Y2zmeeGPs/T5QRX4XBkVnhvLgxqJnQGVZLpDlJxpIk0LzKIbb9xmi5bys
	 Tjy2NbbNiX6Imrn0vJDinpAFKZ5VkTQu3ODYoXJwRjMIlz9kPguzy1oMtMg58EgaLlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
	b=XRNN92DCSyc5XYlsZ21vs7KgnGzjTCR0J+MF9TxWu1K4vS3NC6Xo1sMPJMkhTNDCbnHn
	 oFPmg4ktYJ87EwB8JFmtQFdBksqo9xc0kVAmgsV7cVZnlcwEp392A2F9HrM+8CAnwLU9D
	 DMIuGaVLxAAnaMjTKnKrC8xeuGUJfdIOdQjlqI/ovixLZD2FsBTkTEaY+/W3BacW8k6tG
	 y8MBZKQLGzj5uqst97Iq7Pz87PwL3Da6666WQC+sxPU60tjC9T4ESvBis1H0sAxA4A+AP
	 gfsmu0gVgyYVAsVb/fVpWJ3Xj+QXfCTNnDBLdJ9rZvGJj9RsRvPs2m5syJ8SotgCLpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xqV/nmXf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9FE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqV/nmXf
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4b563403c7eso579877fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797210293; cv=none;
        d=google.com; s=arc-20260327;
        b=iBzLRN/utDEI2opGZyh2f2Be8FuEaWh7xSLkgd8R6xPajNntqgwp4CKjdJkN/CDgVJ
         XsE+EP5xOQRqOuNmQrQi5Ex0O4+Es1dFmPKqFVCiXTaDBMcm24P/nc7gjGCQT/sJ/mIS
         f0vYcvrQYKKy85QQ/40fz+huYbewandeX6FuRAvJl21w8rt+NOa+QFmCFFlR/yZqTU+G
         0IUSYvY66oybLTS/zh5VPOVj1JRZRDeOrNRxzqnOXTxlNKDx4Zjr6z8dzFH2EBuHxrrp
         0wZYjNmqB3C9Bgj7nP6M3Wi95v1IPTfzL3B2preydIuJGQUJ3owds6ZbGugHWbOzi3LB
         OLXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
        fh=Ug2MB2Nvy2tpIczODslujcaQhWHegpdgLLOCDn+2F4g=;
        b=eTAhet4gfEAUaO2RA4cPkBBT/w87ekJD1JNeczBttOa4o1V541n/xw4dxA8aU+NdDL
         9+Cx/VGiIIDLvVMu3HvzinFtLk+pQj2jA/Hx6JiZp5C6a5Hj+cGXU4X/wtzA6N1iuoHT
         +9BPnJSGA6fPBiJk3pdV8YsJE8366yUB4DYeRjieQwxvP9XAc/6a1DDJq00zp1MU4coe
         hG4k0b7107Mjn/U3b7aew2JxRWBcdfiQSdEMmCdFOVDZlaJ6kco4FEl/yTmEobQ762Zn
         7galYuN9IGl2xcu3Flv11fG32USMWc6lWANjly+SAmlYd+VJQHrE6J13ymmWgDZfoHPm
         iKhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797210293; x=1797815093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
        b=xqV/nmXfNiSdjO+N8v6BLZPkSX4nXo2TiaQojUKPeeJSOkZy2FzF5l0B+80q8w/SSe
         shfeMbkrHy5XQgyZzBL+wt45zKzcqpWmYEv4m3sBrBnhBhInIojxgoDij9jJr4dh8mQs
         01Kq8nNuy4zE3HAwD7KR0lzKrFRAvZ3ERa+WwCwdn4KFmDhf7IyorqKc82KGI28Ifv9F
         2bwazinj5v3UH28/IZKjEnrJTO5Zlcb3AwX5neCJX3+s2E1F0Gypix8vW5EzrCdOOFCy
         HE27aOwBejuNc9IvvRq+7gVLGYObAzZEcK+iebqCEMmn49fdikxRe1bb5xWD0mX/0Hrx
         LN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797210293; x=1797815093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
        b=iOQY0IuOSsK/fkPExR0TNo52sPsgnEpeiwkmtV7IuZMkf1RkFrE/x/MnZbtD0df02n
         Ad0A/k8mUCfPZ/4jRB5T2WsBiUEIqSh5HAygcvWdP0OqQ8XerPHhxEGUZJfeZjfsP6iP
         kV2vuWxsn+qbHVwCf5E3BWk7117Uc1sy/+8+ANeAhURNVc22PB9x0OoHwyqw+gKOrnw2
         ZqYO9gd6DmmLYP8sZqgZsITF/o/zoAPAMbmJhzamF/g1icE3IV4aQj8/ugYNxr9of2Cc
         Swqe/tmlgabI2jYRusNZpJmGx5rTjxfsAyb5mPMisjJiFY0nA6h3z0LjQURV+RqTTwFm
         dWaw==
X-Forwarded-Encrypted: i=1; AL+hErHKhbPFClaFwi0GsCU2SZWcPJBuBLyygbFshZ6/VmKn4MOcEDnEPK6z9mxEkddzUvFoWfk0can1U7D+8Qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Syay8WZ5vCxTyWKCqPU1OofnWgAa5Vh9GexTVE8Zkw639iOu+
	9IO6G5z96kiNHJ3qq1kocLiVpX6sJg+yhzvl+GeF2B+Qk99hRyzsO4ZVmCTosUy7ffiDdyPcaa+
	tIDjiYd7I5xbVMSuhOxJpzETMpFWshc0=
X-Gm-Gg: AZFdTZeFHDqRUCdFsiDqmlvV/pYmh+8+ull9vMgWY995vHZrUQGV1b8giEDRJZ0qUNH
	FV/YRxJhj9InJDp0MtsyH61AEtfkYGMF1TOznv5QKF2qAXTi+q6ZQ0dhBvUAOv8dsmuMt74HkvS
	W3FByH84Bq40CkQbYMJ/2WSiTKHQ1zp7mnUe7hxIsOhdAcF5QmWNX69THXd6q5TNW1mJ3MREcO8
	FkqZRb82bKiKXf1tKAzHRc8JCt9+1SIxMom5N/Ki6MoinYpgBr6Syp58Z2E6rY4JwoS2pZRNxiL
	+cnAlPrU78Vo03uOfgbhMkAim6CJVdZRVzEGNbtjbJFmXgjaVES2BT5IlXt303xnuV32b9QEQET
	RFug/QrX9obS/7vhdXERA+KKLsbqK8WBwjrmu3PHbfONsIbO/TwY0fq9UzgwKSaHP0d5Wpv3t
X-Received: by 2002:a05:6870:2c86:b0:48f:e0f6:c46a with SMTP id
 586e51a60fabf-4fef4e96ab9mr5193623fac.56.1797210293203; Sun, 13 Dec 2026
 17:04:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com> <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
In-Reply-To: <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 13 Dec 2026 20:04:41 -0500
X-Gm-Features: Aa3M54p-L6bkRjFtVGQHB0pzPrLZNSTCJmH1r8L_VIYnWkylIxkl6IUPVU7tunc
Message-ID: <CABb+yY3z26CsDA7zgiidg3+juegz9qmduepHV+9Ln9RkrMXScg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mailbox: Add mbox_request_channel_optional()
To: arapaille@atlr-engineering.com
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:57=E2=80=AFAM Alexandre Rapaille via B4 Relay
<devnull+arapaille.atlr-engineering.com@kernel.org> wrote:
>
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
> Some clients have mailboxes for only some of their 'mboxes' indexes and
> fall back to another doorbell for the rest. mbox_request_channel() logs
> an error for each missing or empty entry before the client can fall back.
>
> Add an _optional variant that returns NULL for such an entry, like the
> other *_get_optional() helpers.
>
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
>  drivers/mailbox/mailbox.c      | 62 ++++++++++++++++++++++++++++++------=
------
>  include/linux/mailbox_client.h |  1 +
>  2 files changed, 45 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
> index efacd24a085d..2702367a34d0 100644
> --- a/drivers/mailbox/mailbox.c
> +++ b/drivers/mailbox/mailbox.c
> @@ -408,24 +408,8 @@ int mbox_bind_client(struct mbox_chan *chan, struct =
mbox_client *cl)
>  }
>  EXPORT_SYMBOL_GPL(mbox_bind_client);
>
> -/**
> - * mbox_request_channel - Request a mailbox channel.
> - * @cl: Identity of the client requesting the channel.
> - * @index: Index of mailbox specifier in 'mboxes' property.
> - *
> - * The Client specifies its requirements and capabilities while asking f=
or
> - * a mailbox channel. It can't be called from atomic context.
> - * The channel is exclusively allocated and can't be used by another
> - * client before the owner calls mbox_free_channel.
> - * After assignment, any packet received on this channel will be
> - * handed over to the client via the 'rx_callback'.
> - * The framework holds reference to the client, so the mbox_client
> - * structure shouldn't be modified until the mbox_free_channel returns.
> - *
> - * Return: Pointer to the channel assigned to the client if successful.
> - *             ERR_PTR for request failure.
> - */
> -struct mbox_chan *mbox_request_channel(struct mbox_client *cl, int index=
)
> +static struct mbox_chan *__mbox_request_channel(struct mbox_client *cl, =
int index,
> +                                               bool optional)
>  {
>         struct fwnode_reference_args fwspec;
>         struct fwnode_handle *fwnode;
> @@ -451,6 +435,8 @@ struct mbox_chan *mbox_request_channel(struct mbox_cl=
ient *cl, int index)
>         ret =3D fwnode_property_get_reference_args(fwnode, "mboxes", "#mb=
ox-cells",
>                                                  0, index, &fwspec);
>         if (ret) {
> +               if (optional && ret =3D=3D -ENOENT)
> +                       return NULL;
>
I'd rather not add a new exported API just to suppress the dev_err()
from mbox_request_channel().
The noisy error log is a regression from commit 8da4988b6e64
("mailbox: Use dev_err when there is error"), which unconditionally
upgraded the original dev_dbg() to dev_err().
It affects other existing fallback callers too (qcom_smp2p, qcom_smd,
mtk_crtc), not just qcom_smsm.

In adition:
* Unlike clk/gpio/reset/phy, mailbox consumer APIs (mbox_send_message,
mbox_flush, mbox_client_txdone, etc...) are *not* NULL-safe no-ops, so
returning NULL from an _optional() helper breaks the usual
expectations and invites NULL dereferences.
* Even qcom_smsm immediately converts NULL back to -ENOENT, showing
the tri-state return isn't actually useful there.

Please fix the root cause instead: in mbox_request_channel(), use
dev_dbg() when fwnode_property_get_reference_args() returns -ENOENT
(keeping dev_err() for actual parse errors like -EINVAL), and let
clients decide whether a missing entry is an error or an expected
fallback. That fixes all optional/fallback callers without expanding
the exported API.

Thanks
Jassi
