Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168512;
	b=oZEaVtofTEFe2aQos1Qfd5BrqCytVx0R0UhJC7r1IQNvJJ8ahlXNixrrSjYvw+v4iM/L
	 jDkx3lV7N1MyZRk7AGkKuLaK+jeY/YWi1b0OyO8HCFf5BCjpjk8aPrnxm9XXNtPVNs+Fl
	 7t/Qxk40OUrBPScvXbTk/kbBxq9RjHz4m8bJqp6a4jfoKZZIi6F6pO5ZOU6Z07gj/a8rC
	 k/bCFUyVIB2cDHNDU6PXCTkda4wVMuj4uTPy+K3hNpFRAKaeZ92gBEE57qyDJBt+fIH80
	 /KgJm9x/ek6PxCC2MrQb/Tmahz9MUqVQ/yDJL5XvrXajuXEhfhm9yU63rNkzfos0ImA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168512;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=hfhOVxwaEZoqYgBWCBKJQg77qdzWdVuNvQHEEZ3WeWQ=;
	b=09M9EVVbPinZVXUkS/QAjS1cXlrLZYVc+kx9JLVK+v6P26kl/5AZ5PcKpwrP9ZIobZrn
	 t0RT359qhRufi1ur/cVzVflFCmVmfMkAnKB4nXjUFC/wfw8W58jYv2oUJwgyWo1J5Lw8I
	 1YtzpJOm0caH4gVrI/BA3D2Ti2lknOC1TTpLwXsZiTw2okccM9e3cglkSkuF47O15ytZb
	 hMPogtVsRQ2P+av12u2aBOc1PsT6tMwCaL1Av8Rlhn/WUWCsxfhTzZy8YG091mrdSw6Z4
	 jundApzfgODOS636FzRgCoZQq0ITvVXTzH5Rrt9Axr9aQMVD+VvOcYZAFevb6HXkRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OZFGItGj;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0C4606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OZFGItGj
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386c71feeeaso9945111eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:41:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168511; x=1796773311;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfhOVxwaEZoqYgBWCBKJQg77qdzWdVuNvQHEEZ3WeWQ=;
        b=TSMutRhWb3p4SGJLmcsOE9RogyLEzVgt/gnvnXQCX02Ticx7svyRCcR0ZB4tu0ULJv
         INBTGtI8Qv24GB48kCm9GkB0wHh2wFa0jL7PISknuW7s/G3xCyhiYZ2AYK2TUMhygkJ1
         qoTFIaWrn1gb6hnHQza27/Cjz1gT6B4KbCqDnt7+OlifbE2GzodsL6abzP1955P0hr6g
         /IHrLNIwBqdNM/1Tf8704zxKrmz3eqJSLMSMHmwu+r5uQwz6lx2B8eE3w5ULBV9keqdZ
         hRZ3z5oeq4F69JPnHUCJqOwotd0iCvdBcF34PMJD25RpV7v9MN11rVxUa1DVMvxPfDgy
         tdpg==
X-Forwarded-Encrypted: i=1; AL+hErE/ykA6w/jHYFZUvmgINHbmEH9Def1oE3BaG/g22isloV3ibIUgJmMv9hrjZp7vuBFYDXxSqoYKxpGXlrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xwp+ArnP0Zpzus4Os980rCokOu1vFsHHbJD2Bt4yK7/XQ6HSK
	HlbQB6V+XDSPtOeMUl7w78HKahFsi2sAIhhxRL2nO1cKn2iJ+IO2opeeSolz65ecnUVGni6EMt8
	VZ1ajZQES3uNMKrz6ktlJ9DEXRgdnwmnmVWtu7Lc8YMz/ZXsrFjBjq4eiZxu6JnkbVWsyZBZrFB
	Ae9REPPN82g8yUiYvHPVx+b3cpjIo0ri1OrPtCXsJPJClgtRzxjrtLJMk8HDW3ZWS7UiEQFDHNf
	MZC3H1dwXYoH9EO
X-Gm-Gg: AZFdTZfdfp8fQ5UDo6t666yWO4aGuw6uOl8zxRub7y6wqISmGo2ReKY/Yi0gkxd2Ry2
	EIcg6vbsudL1BKwuDe/V45Z/7XrcrTJMSalKelS8PU/9ljAGAQgRr7PSvOqGh1HoRH7c6hJbHUx
	X0pEhsrg+NuFIbKkG5g51656Q2L6eDkoal92BPyumqqCkYaqFbvwqrqgU4yG0sMgqaeS+LxYiov
	9GvtRRovJbIbI3uqnB/vqMR+XnfyBg2hSMn7OT9WpK+nDI5wu6XeKzqnjdZ8W9BZIF8ewYOnWPW
	YUdXILdHRwKb7+B0hSEBKgcz2vVp7nXhwi3J/+JgoPAxicbmikKF5JVwScTALXKPRtQNnpRrZII
	xJkNEQhEO/FKNc57b8dPm9BVKVyB9OT+kGf4iTk4GCl+ebjdlKsc3kWqgd1xap8LRPHJnvLQ/wo
	NrB93dcuTd1UHinyEqdHjRuCqTN+abwg7/Xr4=
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id 5a478bee46e88-3872e0883dfmr1390295eec.31.1796168510305;
        Tue, 01 Dec 2026 15:41:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385677c01dcsm6300285eec.20.2026.12.01.15.41.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:41:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c41dae9db9dso335096666b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796168508; x=1796773308; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfhOVxwaEZoqYgBWCBKJQg77qdzWdVuNvQHEEZ3WeWQ=;
        b=OZFGItGj6k+XqNxhxASlu++o3ekUsT3lQ3bFYte+/Y0W2pir2K9vChvQ0GZ1OC0FUS
         Z/8Lx9Ux+5NTJgogM2boMdKbPGk1LH/S2IySFKPrL8CVy5HsscXCj0K2kIRBp2K3w8+d
         kLliJLJVAr4vx9KaIuP9Jxx7yAOXpoQ6uHm9s=
X-Forwarded-Encrypted: i=1; AL+hErFsb27hj2fIETR/eiVxtn0wDZUu+h1s7R0lEbrwHrrUwv8JsDNVzSJvKTZTRr+DtTNEzthEAGYNgydEoM4=@vger.kernel.org
X-Received: by 2002:a17:907:9612:b0:c2e:2baa:a642 with SMTP id a640c23a62f3a-c513a8845femr3259878266b.30.1796168508271;
        Tue, 01 Dec 2026 15:41:48 -0800 (PST)
X-Received: by 2002:a17:907:9612:b0:c2e:2baa:a642 with SMTP id
 a640c23a62f3a-c513a8845femr3259877066b.30.1796168507900; Tue, 01 Dec 2026
 15:41:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123145248.194039-2-oss.patchbox@gmail.com>
In-Reply-To: <20261123145248.194039-2-oss.patchbox@gmail.com>
From: Vishnu Dasa <vishnu.dasa@broadcom.com>
Date: Tue, 1 Dec 2026 15:41:36 -0800
X-Gm-Features: Aa3M54qxxO4RGv0txOV7u9AaZPWel9zWDImvlM-Y-BmCt3wmG0CAWtHcXXFQKYo
Message-ID: <CAF+opq2WeZ+xCt1jyp4WpSrjDM=dzDoATBRiBz-dCQeRzVJKMA@mail.gmail.com>
Subject: Re: [PATCH v2] misc: vmw_vmci: Leak queue pair endpoint if detach
 fails on exit
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Bryan Tan <bryan-bt.tan@broadcom.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000e85aa406619b11bf"

--000000000000e85aa406619b11bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:52=E2=80=AFAM Yuho Choi <oss.patchbox@gmail.com> =
wrote:
>
> When the VMCI guest device is removed, vmci_qp_guest_endpoints_exit()
> asks the hypervisor to detach each remaining queue pair and then frees
> its queue pages with qp_guest_endpoint_destroy(), even if the detach
> hypercall failed.
>
> If the detach fails, the hypervisor may still have the queue pair, and
> the peer may keep writing to the queue pages after they have gone back
> to the page allocator. The device reset that follows in
> vmci_guest_remove_device() comes only after the pages have been freed.
>
> qp_detatch_guest_work() already handles the same failure by keeping the
> entry, because the peer "might still be accessing the shared memory",
> and leaves the cleanup to this exit path, which then frees it anyway.
>
> Leak the endpoint instead if the detach fails, and warn with its handle
> and the detach result so that the leak is not silent. This also keeps
> its handle in the resource table, so the handle is not given to a new
> queue pair while the hypervisor may still have the old one.
>
> Fixes: 06164d2b72aa ("VMCI: queue pairs implementation.")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Vishnu Dasa <vishnu.dasa@broadcom.com>

> ---
> v2:
> - Reworded the comment above vmci_qp_guest_endpoints_exit() as
>   suggested by Vishnu.
> - Added a pr_warn() with the handle and the detach result when an
>   endpoint is leaked (Vishnu).
> - Rebased on current mainline (8dac6df92a2e).
>
> v1: https://lore.kernel.org/all/20261106034419.134545-2-oss.patchbox@gmai=
l.com/
>
> Compile-tested only (x86_64 with VMWARE_VMCI, W=3D1); I do not have a
> VMware setup to test it on.
>
>  drivers/misc/vmw_vmci/vmci_queue_pair.c | 27 +++++++++++++++++++------
>  1 file changed, 21 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/misc/vmw_vmci/vmci_queue_pair.c b/drivers/misc/vmw_v=
mci/vmci_queue_pair.c
> index ceafda4bf32f..f90d99b14128 100644
> --- a/drivers/misc/vmw_vmci/vmci_queue_pair.c
> +++ b/drivers/misc/vmw_vmci/vmci_queue_pair.c
> @@ -2387,30 +2387,45 @@ int vmci_qp_broker_unmap(struct vmci_handle handl=
e,
>  }
>
>  /*
> - * Destroys all guest queue pair endpoints. If active guest queue
> - * pairs still exist, hypercalls to attempt detach from these
> - * queue pairs will be made. Any failure to detach is silently
> - * ignored.
> + * Destroys all guest queue pair endpoints. If active guest queue pairs
> + * still exist, hypercalls to attempt detach from these queue pairs will
> + * be made.
> + *
> + * If a detach hypercall fails, the hypervisor may still have the queue
> + * pair's pages mapped. Freeing them can cause a use-after-free bug if
> + * the peer continues to access the pages. The endpoint is therefore
> + * intentionally leaked instead.
>   */
>  void vmci_qp_guest_endpoints_exit(void)
>  {
>         struct qp_entry *entry;
>         struct qp_guest_endpoint *ep;
> +       int result;
>
>         mutex_lock(&qp_guest_endpoints.mutex);
>
>         while ((entry =3D qp_list_get_head(&qp_guest_endpoints))) {
>                 ep =3D (struct qp_guest_endpoint *)entry;
> +               result =3D VMCI_SUCCESS;
>
>                 /* Don't make a hypercall for local queue_pairs. */
>                 if (!(entry->flags & VMCI_QPFLAG_LOCAL))
> -                       qp_detatch_hypercall(entry->handle);
> +                       result =3D qp_detatch_hypercall(entry->handle);
>
>                 /* We cannot fail the exit, so let's reset ref_count. */
>                 entry->ref_count =3D 0;
>                 qp_list_remove_entry(&qp_guest_endpoints, entry);
>
> -               qp_guest_endpoint_destroy(ep);
> +               /*
> +                * If the detach failed, the peer may still access the
> +                * queues, so leak the endpoint.
> +                */
> +               if (result >=3D VMCI_SUCCESS)
> +                       qp_guest_endpoint_destroy(ep);
> +               else
> +                       pr_warn("Failed to detach queue pair (handle=3D0x=
%x:0x%x), error: %d, leaking it\n",
> +                               entry->handle.context, entry->handle.reso=
urce,
> +                               result);
>         }
>
>         mutex_unlock(&qp_guest_endpoints.mutex);
>
> base-commit: 8dac6df92a2e66e2098bbc69061964cfe7e8375b
> --
> 2.56.1
>

--000000000000e85aa406619b11bf
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVVQYJKoZIhvcNAQcCoIIVRjCCFUICAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghLCMIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGizCCBHOg
AwIBAgIMdQYugyVYDknC/2YmMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDcyOTE0NTQ0N1oXDTI3MDczMDE0NTQ0N1owgdQxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzENMAsGA1UEBBMERGFzYTEPMA0GA1UEKhMGVmlzaG51MRYwFAYDVQQKEw1CUk9BRENPTSBJ
TkMuMSEwHwYDVQQDDBh2aXNobnUuZGFzYUBicm9hZGNvbS5jb20xJzAlBgkqhkiG9w0BCQEWGHZp
c2hudS5kYXNhQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALJN
bxdUbdyVCC5+p84oMZV85t4UyLKInxbwV7DuQoOfJBmcptQGyXFf9uex5ov1uLHJzrG6UYM8BM3t
cULfSiw8xtL2hRYfJYiNJY83QNMDrpWU2wCWZ0OADXMqQT2bH3AJPjvW5zOmpyg2kYZP6I6E4zhE
ouYsoRb6JvOlhHS5nZP+gLTk9w+Sv+2vFgizFoGsD+jR4+k58YK2a/z+nVK9GgoOoqmGpKLM2Zzd
h4ySDUZhTqbTCbqk7u4H9D4aoQweFUL5bOEWWU6U3HrjQzYp23sQlBIEgl3fY3N+Meg+MhM1Orsc
GrrArWLf0t/fzW95ql1DCGxKx1IF5IBavDsCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQEAwIFoDAM
BgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3Vy
ZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcw
AYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIARe
MFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZo
dHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBo
dHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYDVR0RBBww
GoEYdmlzaG51LmRhc2FAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQY
MBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBQ4Kwmi33itHq3e3nwe0AVfgFSY/zAN
BgkqhkiG9w0BAQsFAAOCAgEAByMQAKleXIKIZXxdFA0hdOp5cI61fGL+TkoFSypS/YLkRkssDMKB
G3GphqIRybk4nMrDAus/xXzH1vWASf7ykyC078idcV7GsP0Vr5T4egL+PTWAP7xLBbrnvBbD9UKW
6CYXF+JENwxhk8andOsJSEvYDKkUpATvQH7M0qhzoOVIhz3Y/T72zKQp0SEo4jSnFclaIxI0mvjc
RqAYsWQ1wX++9D4o4N1e8GsK+X24vStCxQOnGLq4+4EYzQUa4xFO8cOIwYEyBC9hy7E5SL8RUAGe
XRh0wNPPZSQqXbXSwyIeZQtxOXAvE+7bZ3qfAz6pDBYut4S1fRwyrpZOKdW4Z1O8IMBKxcK5Kebw
SkVN4JkcqfhrKKPpsL69tuAv1IkAYxNtclxN5faXBoV1O4yJWXfjGxpzK2HZjLTGVJwe2+3xwE2Y
SpixfxUZNzoVZv3rn6AqjSDKiJeYL+qnfwE/vggFC6qftAa8pHJ/bFQCJ9cG+SL0iLimJr7/5BBM
F0poNkmBzv+lA70+VLQgK+qWnpOcAIsuY6Dwpbkn1ms7vSEv8f2jWXPTnmaTgWDy1LmEhdPj4xXC
COdmOWWckbUIpoyUQp93QBcSApiWHt4F0ilRNDEh77HHWnUXB57jknULE+Y6ZNQXuXv/FAYYx/IA
ghvIdVKGRE/DpuZ1OKtrdpUxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBH
bG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIz
Agx1Bi6DJVgOScL/ZiYwDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIMwXsySALdjS
vqtwU4bsYyuv1aWIaqtxINTjCI0bvub7MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIwMTIzNDE0OFowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAFt7IaVEDojRs+u4s8iK7D+xE/sx3t4Row1gflDRk/WSNdco
Od2B77xMpAKOHUVMXJF6Hc3kG2b8eTLnOI4fzusVFsfEuDDYZ7pGmz5WRVD4ZAb/wnoAdvNiH4Uq
k6FwiuYiV+9sfeFZq12MLVUMEZ9/XMurQkT+IzWy/sfv16y/PxecsfRDclvbE3mHiTn9SzKAGRSV
VdG4fB5l2DtUG8mc1Kf9lXujBnfqmUAU76yziq7xIYr4WRNo9SyfX6zRHEil/md0l2oOpmo/vsFM
9Jdn5alxCAD4T1uDQj8NPKGrMBxwNhT637EJl/3u/pcn1OJ3EjVuXs0vfqLDd++G5Ns=
--000000000000e85aa406619b11bf--
