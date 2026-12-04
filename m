Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395556;
	b=iaESTJEA7I8+fIIA/L+EisBj024Y68UY/XMjgL6GEEf0L7y7yCmkyG0mSVe9l81EvXM+
	 dg1TYe4mcFSrrkjMtvS9b/+Z0K7r1ufj/RPL7fDjsMIoQ4Y2YNX0H+ZhMHyQLUd+l5UdE
	 3mRebE4NKtk0TcVLAhsx5aLhISq/Ea1iRpdV98qC3ye7RxUmQhmDG9Yf6lov+9TlOk8ER
	 izYFlaR2CLGJl5d/NiYQHlWHzkPyiOsdUfa8ePqr+nVNu41u0GUFgVbN4kk0yd8+stJKG
	 R0gw73xIYRpw6P7bDiv0UtMa54qEdsTxjGViiMr2Ycyukg1oY6EcNb6FsF/t7HSzsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395556;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:X-DetectorID-Processed:Content-Type;
	bh=HGd3WEVrzmzeVy0mQn4ShCfc7PfWmmlRYftq3moUjSU=;
	b=05Eeqp+4gWeaCyWnnOHEMksFTWeQKzzlkdWaIzA73DYCDOZKJeTkeXaTWomYwh+XjTeC
	 MWtTeEFaxtFfAag0wKbkzFYr6GUM/6AMc23fC8Ut/LozqwXI5gC8JyWGIDxXleuN4XN9H
	 SxlPG4HLe7IBfoaENLnpUVrIpNBB2Wk4x9ADja3+qPHEDQf1Yo/7dFO7kdlf4y/7Wwtdc
	 Sm0/Wi/KSLacpvvk0C/JjKqG6VoHVoXlB+rGLQQe7svsxWAO5PtiLrW9/WwCSVdXEs+bB
	 NLvyfA6eUbOsqrnw4cylLUjm5vfb1BVRv7lrGFVXHP78WKO+UilkaBnG36wR3LtEyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Vg/0CkM8";
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D67606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D67606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Vg/0CkM8
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b51389f58cso9988337b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:45:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395555; x=1797000355;
        h=content-type:to:subject:message-id:date:from:mime-version
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGd3WEVrzmzeVy0mQn4ShCfc7PfWmmlRYftq3moUjSU=;
        b=H26hrHrvuQQheXi6cJJDdXK1LRQkeXWmDTTAT/V3czJX6bW3o3+GPiV95lmn1zz3Da
         wAbSd8yVO5THwwgbvAZSUn+nphpEgivO2yHSF73IoUgO7901LVAOTb2Btd0p3zur12om
         qdo6E4F54LnSTUuMkkTJ1ef5IcvkG+DRN0GaSK+oH4E1bNxToKoxi8rNCHZHF9QfQ7UB
         e85LR6+v+CsfzdpdHtngnzuwMfRqit7eBt20bdi41gRpxnjKstmh1Feq2pQYRWUUEhbr
         4Nw+ZDr+PiKyJzsCOv3vv8aznFYvJRjfT+3AjDkfuU3Ufe6ULaphXWxMj2GQuxghEhjR
         NUWg==
X-Forwarded-Encrypted: i=1; AL+hErFoNQBtAwrSlpkjSqSL2By1V0SVVgqScRqtSylcLCb2CWjglxgBts3ApwB3JJ2vkXDAuEqpFXQmGAY93Ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1zFGBB7/+r8DENiLpq/400nIBhhCQq+w9b4XCcXY4uK9QYn86
	Ffi/+U4mZE8qojbtPRAS0RIM2hWIHUogLD2a+b5Eia4zLWl2hLYL9Rl5lPFTLdMEwQDJcsrET43
	1SK6F8rzeB2vHVQekngFGFk4kiiXUR3J2PGBtFXt+BLI0vK1wDyZT9xSZC3+/XEvX8IE6aWKjXC
	UPpSARCz64NEWSL+13W1rsRsa8SdgYJENdVtTrSBCSXosVnPp0M2DSVARHB9g0JvhRo/lYGxENP
	Tm2OLcLCcgGEg==
X-Gm-Gg: AZFdTZeVrYIShiIeontR4pEh047zCa9D4tD4y6usDmxHUmfPWwsba3GI5jiDBZSYOGz
	c/o49L2VoP2bFdloVW49PRQJTulpgrUl1vT4j0Ekg1KdjG9DQMCCv/7IRi7lD1jK0sblKRLAO+Y
	fDwbT9PC31Z6xa8pWqdWqoQn0hjS1V4hF3qWX2M7xxhmOTs3ibchTrbhQXuWWNbCi0HikUkxYLb
	S2ixdKjlMj1ZiEQbiuHjX9ETIi9e7URcE01fbFflS9DaAI6ENHj6Kl//vydOyvew1nDGRC+CvIj
	eWbzcvLjjLKJNbaGlLtjWvfrAwTJX99iexnlDt0BBmvZP6grh7hjF8cnjdBkJhxvEMIrGv1LV6q
	M4unAtdQXwa5M7pb1hCzfqFatwfNrfvzrPiQMM9XXvyEq0iUCMhy+av+UwWAc1GGRR98Hxo+CLT
	Qx4fPio2u/TKcw1X57Ga7GLRyVSxgFEQ==
X-Received: by 2002:a05:690c:6210:b0:8b5:fc2e:5b12 with SMTP id 00721157ae682-8b660d8b79fmr9656437b3.72.1796395554879;
        Fri, 04 Dec 2026 06:45:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67f0cd008d0sm28156d50.13.2026.12.04.06.45.54
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:45:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67c0efb7b97so1649575d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796395554; x=1797000354; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HGd3WEVrzmzeVy0mQn4ShCfc7PfWmmlRYftq3moUjSU=;
        b=Vg/0CkM8jTObzFWZqzFt9shcu5OveVtCf3K3o+e+434wPu/bUR3evy0SeYRvMqybah
         r/PQYUcAhCCXyXUfywf+OAy/ZONgIW3vDtdDTm5exiTzsFwLg7sWDb57baKRsF7wOenr
         t+CFETykSuM0JYOANdIb9YRoCeAsJaE1G7aq8=
X-Forwarded-Encrypted: i=1; AL+hErE2YXBx+vcjptfMgj1SNnGebB2UNj1qjd3FarRVbRG9XuOCJDAXVb6XeT/MV2ElP76as5PfjnWbgP4qJEY=@vger.kernel.org
X-Received: by 2002:a05:690e:1907:b0:67c:1268:ca92 with SMTP id 956f58d0204a3-67f6a3b8a3amr978184d50.2.1796395553780;
        Fri, 04 Dec 2026 06:45:53 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67c:1268:ca92 with SMTP id
 956f58d0204a3-67f6a3b8a3amr978179d50.2.1796395553357; Fri, 04 Dec 2026
 06:45:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Paul Ely <paul.ely@broadcom.com>
Date: Fri, 4 Dec 2026 09:45:42 -0500
X-Gm-Features: Aa3M54qD1Q5zVGK0_YPmp-ndRfjDiys_tyDzesRkMfmqSL0rhJVtSbBNpIjfffI
Message-ID: <CAEQnVQ=9iDA4PHPeHpTiGRxqgc5zLg0T50boF-yinytQAq25Rw@mail.gmail.com>
Subject: Re: [PATCH] scsi: lpfc: Zero the RAS firmware log buffer before
 copying it out
To: devnull+zzjas98.gmail.com@kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"Martin K. Petersen" <martin.petersen@oracle.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000e2f6c40661cfeea4"

--000000000000e2f6c40661cfeea4
Content-Type: text/plain; charset="UTF-8"

>> From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
>> To: Justin Tee <justin.tee@broadcom.com>, Paul Ely <paul.ely@broadcom.com>
>> Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
>> "Martin K. Petersen" <mkp@kernel.org>,
>> Dick Kennedy <dick.kennedy@broadcom.com>,
>> James Smart <jsmart2021@gmail.com>,
l>> inux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org,
>> Zijie Zhao <zzjas98@gmail.com>
>> Subject: [PATCH] scsi: lpfc: Zero the RAS firmware log buffer before copying it out
>> Date: Wed, 02 Dec 2026 21:41:02 -0600 [thread overview]
>> Message-ID: <20261202-kbug-l979-v1-1-a100dc314740@gmail.com> (raw)

>> From: Zijie Zhao <zzjas98@gmail.com>

l>> pfc_bsg_get_ras_fwlog() allocates fwlog_buff with vmalloc() and fills
>> it from the firmware log entry selected by read_offset. If no entry is
>> found, the reply is copied from the uninitialized buffer, leaking
>> kernel memory to user space.

>> Allocate the buffer with vzalloc() instead.

>> Found by a static analysis tool.

>> Fixes: d2cc9bcd7fa3 ("scsi: lpfc: add support to retrieve firmware logs")
>> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
>> ---
>> The fix and the changelog were drafted with AI assistance (Claude Code,
>> with a second review by OpenAI Codex), then reviewed by the submitter.

>> Testing:
>> - Compile-tested on x86_64 (allmodconfig, W=1):
>>   drivers/scsi/lpfc/lpfc_bsg.o; no new warnings.
>> - checkpatch.pl --strict: no errors or warnings.
>> ---
>>  drivers/scsi/lpfc/lpfc_bsg.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)

>> diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
>> index 7354ae9ba8e5..511a968c47eb 100644
>> --- a/drivers/scsi/lpfc/lpfc_bsg.c
>> +++ b/drivers/scsi/lpfc/lpfc_bsg.c
>> @@ -5489,7 +5489,7 @@ lpfc_bsg_get_ras_fwlog(struct bsg_job *job)
>>   rd_offset = ras_req->read_offset;

>>   /* Allocate memory to read fw log*/
>> - fwlog_buff = vmalloc(ras_req->read_size);
>> + fwlog_buff = vzalloc(ras_req->read_size);
>>   if (!fwlog_buff) {
>>   rc = -ENOMEM;
>>   goto ras_job_error;

>> ---
>> base-commit: 4be084ac36f95f95e21a1e39207e87326967a73d
>> change-id: 20261202-kbug-l979-745c05aaeca6

>> Best regards,
>> --
>> Zijie Zhao <zzjas98@gmail.com>

Broadcom has already made many changes to this routine based on other
code review tools. I think this patch is incomplete based on the
additional issues we have fixed already.  Our patch has also been
tested in the lab.

Will consider this patch in the context of our existing changes and
let you know.

Paul

--000000000000e2f6c40661cfeea4
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVSQYJKoZIhvcNAQcCoIIVOjCCFTYCAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghK2MIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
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
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGfzCCBGeg
AwIBAgIMfTolsPHVUUiJJy/mMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDExMTEyOFoXDTI3MDYyMTExMTEyOFowgcsxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEMMAoGA1UEBBMDRWx5MQ0wCwYDVQQqEwRQYXVsMRYwFAYDVQQKEw1CUk9BRENPTSBJTkMu
MR4wHAYDVQQDDBVwYXVsLmVseUBicm9hZGNvbS5jb20xJDAiBgkqhkiG9w0BCQEWFXBhdWwuZWx5
QGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAMfcjiJ6tilnI1V0
GBy6osGJOj3vRX34o+H31v+vPgMxV3tUjGzdt4sakA15iteBXpSxdOZZVpHKGYMtKEDRDyNIBEnq
iId6lRoDnFAsEvnaOMvg29iSc9gZaFsMAV8NLrmVgatBLqETEHgQ4n1BrE2+pRoymE80Zf+Qe5W6
GF5zYMjxe2smznZoexz/BISo+5QDZaKZKtmoZ3ApyLjKz1G5Q2hUhmZWHvMu/eGSXP59UaUUmelW
ZlVs3E0h345YpaGuBNlquYm35nQ3ehYjm2jqaIh7F7K0+eF5TPjcMLpqnpak12xIx6BCxmFi8Oqu
Gb9+KrrAD+KPgqzjyZZxdVcCAwEAAaOCAdkwggHVMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8E
AjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxz
aWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDov
L29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EM
AQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3
dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3Js
Lmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIAYDVR0RBBkwF4EVcGF1bC5l
bHlAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQYMBaAFAApNp5ceroP
ry1QLdugI4UYsKCSMB0GA1UdDgQWBBTc34vK15RY7h33segpWeDeAloTGDANBgkqhkiG9w0BAQsF
AAOCAgEAb0hABkNonbsXXPrDOwB9B9lRtVhdRszakaT0zWubTTtHAV/XTebY1b4caUC2iX9AJvr0
XTJrFAiLtJ6eeP6yQOjD+rBprWauwPUzydJWEftECpX/lbPgZLBSHx22euCSnIm8HNj8o0bMi+Ii
plCW6kU56G1krQY0jrqDJCFgH4Wmp1TrKi36iVTIXyYLDtPOcSXe9hLmeUlQuL4nAoB8EsI45w4a
5Wi/xS7vGQLXzXAQ2SY6Yuseqhh+QcXvzeb0uVB54edC4HFrVX9DtFzHXoyB9s0C29MZm2zpFPNS
DgwnsmTsvpPuLELuuaJvIKnSHHR9FKrmQZbmz/i6KyBt0enmjNk7I7vAKQa8IqZxSrjvR6tYExiq
BP9ZuiXJnuqoPujFE7kphkUjmK76yv8904eZNflTvcEDpthD1boifOzT78iQ3fbuytR8LKx7tzGV
Ga9+dcLBcR/eP85Vmc9NW1frtO3dRd26+DHs1lXX96Em5AAlvBgDw8b1GfyEvfimBkxTIWxR3mBB
jAMkNKrfvV7NxS9AfcFu4fvxuBJc+t2FN1zBc8VyVyn9ZBeJ2DYS9uQ2x00QPXMHqVlAT5fBanmS
n1fgcSTdHEy1fzVZIAtM1XMIWy03bJKNBwUebgxHKHSUCZ7VSMHE4jyERMCqkvTxU6h4JJ7YzRrU
jhXYo8oxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52
LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIzAgx9OiWw8dVRSIkn
L+YwDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIEpg0bBrz5DTFV2s+ej9ymYNvEOT
oDrSHQDWEAutlGBWMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI2
MTIwNDE0NDU1NFowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJYIZIAWUDBAEWMAsG
CWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUDBAIBMA0GCSqGSIb3
DQEBAQUABIIBAHXF0X/b2wAGXGKtSgDm/jt2PnN8ORyC92oo7h2noJhyRZINW4GU0yboXDwFXweo
IM2F40vK/GPKb4qNbyxboPGsbeuujrYCQh/QADiy8Biqk8agHyli2w/eXXOBoJHMLE8lCgvIWIF4
qnjoSDPohkiY0TRJ4a7MeJG5qvvo52QQoPShzO5cMFdDZ4qCwTM34jrwRV9fGdpHu/AhEaVongP0
oEoZ7mhh22lCu4qbExzjw8XyR1YDJ6kc1mwezbZX9yvvlotXG5AT2QQ8LRvUawWVsjxBv/woOn86
rGbIAseQBLuB/hAjquqfvA/eVc8O1fn2tSdAMvkSzOntqwp+vUY=
--000000000000e2f6c40661cfeea4--
