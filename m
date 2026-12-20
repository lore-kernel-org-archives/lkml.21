Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751444;
	b=xLmom/5ETGrH8bosk2ZziZp7+1mnwJNizSdggAKNFxxLPVn90u34b7aRBKmbSyYErRxx
	 NzAbjJF87hBWHPU5an+qCGMxLL5C29Ff5vPzxQfPACRXCmZXFll/dAoSQ51QVksEJbD2U
	 3ECTM33J63dEajMB9io/Ukerqtge9PhAtTTesw3sPBuU9MbSKQY+VXPqlp2lIfTdr1gCy
	 aedcGNJ9UvtdR/KFmxcW+gQAbmaR4gF/K27BgFL99pNJitxyEKblpOrre1BmZjDDOzc89
	 09tvhp+j7k9ru7dGb5N1aNc5BFyVfZdmMxMv6uh2QuACWDcQ68j4hdkeKjyFwBVTbog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
	b=SlIU0IpOLjtn2H7uTEdl9SOoprQJjgjEjSfCQZDYoNYJvflC+m8MTX4cG1OkEyRUO9B4
	 0xrFi+iB5SeHUzBhI+7ZqHBm2CajAdSbnCQHqcPSjwTk6zf2ySphjWLmusCp9ihGp+OLf
	 uWuZg/vJMVElgZ8erlFtrPnFewu44Hel9zmJ4RvyeVA0hb76WFnqx99PcgsGtGOo2CFIW
	 jMkeY1LQL3MDZ74SHIRX/JfoRuL5zX41a2DiX8MRf4sYh2/WjuQmfBrb4T9cjTaEJUKHP
	 YWGSBhrIcrwCIl9G2qpS2SAAt8JY6rNw0PRzqzOfFJ2EJVIVdpGpHBgsBRAcDci17ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU30YYqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8141E606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8141E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU30YYqW
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d4cc6a9bso250558d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751442; cv=none;
        d=google.com; s=arc-20260327;
        b=FhSdU7UbYNZvrUzUopL2cNCbiFRCeT8/EGRn0xoLIXZq3FSRGSnZIBCQkuNdh0yx4t
         GplpcTmrL2PZbjm+DrrdtYmnF45tHGqmSQ5KQnZeX35Fh/AKf+gA6SIBhCwEUtW71Pwy
         fBHWG5jkldIAgbpa0P8apS/FVZyQDBbnHQ+w0NnRra3cv7DfOQgwlHCuSmuNBzJWOjAy
         pXoP4T9PrQyOg0Z7HV9PenkJCHCc3oPITjuzk4kVGJSb6SmkLwUbP5FyusIz1g2zGtcW
         9JEHuVt4JpqrDv+iHx6R4XeHA1l2MHkxNzHKtP3YoMJfRKSN6gbW+XheOz2OtsR4AvqR
         zAxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        fh=0VxOR1nYA4iIRUwrZdSJ7NQUWvNPg27u8Ql3ng9aPOU=;
        b=AjioAS6zMiGH6wU9cZepCL1vd5DG3a7MuYhrFquLIA3AottFDdYXkhINzAvKoNBZ07
         SDl+2wd5uuoiceCS0Wm0lBTNVBHZrSW71Kl5B5I2AodsETg+YlV1anzrkme819KyvHS+
         6nkAq9y2Qb9hH+JlAx2b9VeHcjrU1vNFr4OhlWjAqmF4eka1bRq602ecxzqFNXH57cVt
         hjT/1I5+4W0VGszag3Vs/4oKUqj9Et8JdkGLe2+JlTuqWJwBQJP+itNfamc0oYu7b4iw
         HCQD+d7YrkkNqDodkxv67O/fyIg+amQQOz1AGcn28TgupmNEsyfTutXvYP+taap32Bw2
         rTRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751442; x=1798356242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        b=EU30YYqWMe/aNrc+lOQo4JYHMlnSBBF7+gnE/7/MpfwzaVTK4+2dwy2oJ2U4ozQS7T
         t//U+LQ3kefVozNE84ZxWpfcj2UIdBwVAXCLFX3K0Mg01lGShXAYFaEszTbGSqGhD/f3
         ZoLh2gqxC3yhOgY6qyDziJAkCC2gDMdWdg9GydzuMX5MazA5T8ELmV5G4gkOAghFOa9u
         wLIgGl6ag+zIZW4j7S3BsA7O56pWDc4sHOhZgE5i9Mg87eRLHU3u+dMqhtNS/Le+UmkI
         u35fPlGtWUVWDrTe9n8lnWIYKsj17QgoKb63H6NQoQMCpZk4jjC9pVWCQ0ODKz2SDKTb
         4noQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751442; x=1798356242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        b=Jyxq2T9yRHCGpHkx8Lgrtg+jJao78B1OO9lfVCw4polY+EjozURD5Aqa1i7Xq16dR9
         DM5jr3gBn7IJFKNv2cHotgKlpbZ6Vlr5hJh1TLqPw9LOQPjGXnTWaBbgSG2fBdalBvE3
         BAiW5+95f937AFgJJLJ/9reek7XNrjjfEguzjVl3OSR0fSm5rJLMwnOPd3P4zMYBxH7G
         88JMq2o9fa0tBPyV4dgl7DQoQGI1u9lgaDqq0s93EiA+PoaRFpjBHDp/bVqcZ2DldnzC
         CPFs6t5dUjfz8zVqkDwUMAT6rCwQtAAxnEWqs6RwvTdY6S2P0xUcSm8VX2EXanWcigDe
         tPBA==
X-Forwarded-Encrypted: i=1; AL+hErFE/iBha5q+aw65iCq99cfFuii9HwkbhICJPqDvSOpDHXB11cz2TXD2MJRWs94iccdJxDiZMX5WeSCovKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8NppmMMdq6wK1UtB4kkeUz1o3Ef+RWDLJ9MdWkx62y5DObikE
	3EVisHoSAAYNw2lsIaw0asTymaLUS9aOOkvkRZJ3bpQKZmz6f8Z74FEAxz/4axlzwRBjk6hmaho
	vVRJJrx6CwQDgSt0RGva+V4/f5WOPtp4=
X-Gm-Gg: AZFdTZeVV/oGKSCjmWQlFRVBn73ayhvmL7paX52EPhsPzQxXgrWtR3U1fk0kmpMlj+p
	YxqslMiQa5L3WMlL/N1psQ/JP65AohemfY7K4quybZBSzn4hi8k0bSL6pjLXtw/9MzBLIbPxHmW
	rYsyGK85l37lKkOvVTDFUq68MyckegX4Tr1sTdry2pvK5WuAJdW+19pWDMpW1GBN/F8NtysMhDo
	JWTzuMbse5y6h9R6qfxNf6wr6HJJ2Sij1aLdS3KZmvQgygAl7SMCnYQ9VHE8TJPEnP6efCLhp8E
	OnKaaT0gCMnU8ZodoMcbXcZcDndUwVjn2k/h2UPlPfHhrizlOAjewOLxCPyTVTR5vm079/W0pE1
	YgKI7+zo1ahOZ6i4Ek4mUvJh30+2vjYos2NSRMqWIgHtA8fnvjWlU9yM8AQco+D4ws0E+W0MAJb
	5he0W1
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id
 00721157ae682-8b8e4e3a5c7mr11969597b3.45.1797751442626; Sat, 19 Dec 2026
 23:24:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219030547.3439736-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219030547.3439736-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:50 +0800
X-Gm-Features: Aa3M54oYIJn_SR8bAWSJCGpUwPURWvZYGyHcO7FxAQxqWEIXkC5ViqBqJAABBvU
Message-ID: <CAAwbnpdxWHVxXYfGya7QXrAV2ZU1BJgyiBE47YvnjO0B7umZxA@mail.gmail.com>
Subject: Re: [PATCH] nvme: hold transport module during sysfs controller deletion
To: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me
Cc: hare@suse.de, dwagner@suse.de, linux-nvme@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 11:06=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The sysfs delete_controller operation deletes a controller synchronously
> outside nvme_delete_wq. A transport module exit that flushes the deletion
> workqueue can therefore finish while the sysfs thread is still executing
> transport teardown callbacks.
>
> Pin the controller transport before removing the sysfs attribute and
> release it after synchronous deletion completes. If the transport is
> already going away, leave the attribute in place and return an error.
> Save the module pointer before deleting the controller, which may release
> the controller object.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 77469214829d..c0b957d1c30b 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -496,12 +496,16 @@
>                                 size_t count)
>  {
>         struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +       struct module *module =3D ctrl->ops->module;
>
>         if (!test_bit(NVME_CTRL_STARTED_ONCE, &ctrl->flags))
>                 return -EBUSY;
> +       if (!try_module_get(module))
> +               return -EBUSY;
>
>         if (device_remove_file_self(dev, attr))
>                 nvme_delete_ctrl_sync(ctrl);
> +       module_put(module);
>         return count;
>  }
>  static DEVICE_ATTR(delete_controller, S_IWUSR, NULL, nvme_sysfs_delete);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
