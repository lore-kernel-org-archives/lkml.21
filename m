Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062324;
	b=0lPSqRKxBOHwwSrHCTDjBJMepru9a2TUicrvzOcmYwWPw42gLQdBQICNyk6dhbhBdG6+
	 my2gLxK51I/LF0OdBYUXW54YJc4toK8JdDZ/rW/QDcU+yep18VMxTQ/6a0NmApJ3tGx0A
	 hgG5/MlUOYm87R75IshEp7feKqVJi3Ipnt6mm6hWzxc9aphVfHUxO4WRJ3lybidcpvVmu
	 A4atOqKy4jc4u7LtUhxebeAt3VtvRAXl65O17hqbVl76RJ73oLaR5JvpCsOnIrv9dbcdR
	 kJdOqb1awf87ldHJl3SBBz/vWIMZl1itYIlrpUMyTWIAwRHGygdMylKZyKeV5T/SxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062324;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=EEBC2M295qHszhpxOrHrF+pEs/2XJaPwOVua90oQ3l4=;
	b=kH0x02wcWHuHL/JmT7OaaCY5BHw2t31EUGp3COkfQ6uFvRzlcj829O9zCKt9JD/kXJlb
	 j0lGWFIULdq3dS4XAkXURZtKr0QBU8rM/VqpRgLipVD7sCGJswJb6NkdCj9aEva4nE+Xt
	 bbne7AlVQL5R07e9hCiBwaAWI6N0OwjLqqwVi+FkiISIh/YnPkcJEgHTuaSrbH7YqorPe
	 WAoH0vMO+8FyM1bp5xLvIY8Gcj/Nx7zBtSSOkMjMCar4kVBFoBj+nN9a5a54wQcTGQn9Q
	 oR+6wrlHEngLQLyttCiSIhdnLUPCEO/Fijd5I02B6OLGbVR4jIrOX3pawLzhBDL6RWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a9OHp01K;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0411D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0411D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a9OHp01K
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso10147464eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062323; x=1796667123;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EEBC2M295qHszhpxOrHrF+pEs/2XJaPwOVua90oQ3l4=;
        b=S3P32Puzbr7WTitnLncTVYqWW4ZrnuRTXDyO+PVMmJCVN3QaNcjzosfgPdCEWAbanR
         i2C1ckpKswtOfwdCKyX6bSOZg50ZLzD7LPfuN2sy25J5mVRuw2+FikZTYmMROIDfPfpV
         d/iZJDM834R3r2w0HBHPQycDp5nPYw937Kkqg9uVwkNA55bL5njQCcO3io7GOb1iC2/L
         D2081WCX1rafHvisconSFhe+RDEiIlSfTFIIHxLzrpdaq5KHPrwLmYb/mC5cQl1mBeKp
         m2hnR9TKmIXH7YIasxU2d/YPgC5J4zDTIZn7EeVyrdYHqszaXDmcYqS/55sDlpV0gZCY
         c+XA==
X-Forwarded-Encrypted: i=1; AL+hErHUIeC26OdZDxjyR/jXh+ZRJZC/sMbjcuOjNWcySCyYRSPc2zBkpxF89aFf6saMpGBK0inDRNQt/M1u40w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gParQfQXZlESReWjN0Ht2gao8yd5I8T9uOQHPHddXVKadG0tA
	12cYGyJUhNiJLClpuhKEQlhXNpx8qF6sCn0GhOfZ9wr/PsllOO+RUqtZz25A+H0A7Mu9+u0aAHv
	Q6GIuQes7Q1djd1UvykRDcO2sqY4fhlztERbgguBu7aiN3Dq5iLgYkqKe/oDmpIHN+YUYi4Cf4C
	UatKokJRW0PX1Pc5duR4D5ZB7bycLIS8oxt99QVBcJ8cYaEgZceufHIXx3cx3YV6zqjk38+oxd0
	eN8pRccVSDJ2xs2f/8=
X-Gm-Gg: AZFdTZcInrTZopzwn7UoV0JFb0bClgxgThqcn/189fh9hkxS1emJr7YGsMwRGivJJzh
	WBCqikkMqMU90B/m3slyZrNbK6ViGo2fHGieZVIXE3MfaNOvGJN7AYqbdXkReQhlKBkPZVa7MM0
	iSAceO5dd1XfkfiS+gSnQKCapQV75dQiPM6m8uSLT/H6N00FZYw9lTZyxCN/ow9vq7tOzy8tN7R
	0OEbkzc8zSkYT3CyaGKDs22APiGYugADpCDL/LBh2qBzBtfgaU+lAMEy01DWJrimFT4ase++V+i
	4XJnBpToAoy3dgYPQj76+g8e5YDfCEq8bwI9GG7pnfsgfjEkfQx1pjgi3jeLFMGLRx1pyCCeA6h
	jP9DMAYgORIA4MeZKFwHXDuS12uCkMZos3Lldb2lrdOtZLnWD0JDNPBx5OG/gLhrFaNjpUmrUEM
	edC81/cm6JSoe9nbyDu1pMpt6hOu/ZlP6veQpneQ==
X-Received: by 2002:a05:7300:c00e:20b0:386:c3ab:ab7d with SMTP id 5a478bee46e88-386c3abaf3dmr5938400eec.3.1796062322738;
        Mon, 30 Nov 2026 10:12:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3869bea0c92sm5222597eec.13.2026.11.30.10.12.02
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:12:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50713860c0so886038766b.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796062320; x=1796667120; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EEBC2M295qHszhpxOrHrF+pEs/2XJaPwOVua90oQ3l4=;
        b=a9OHp01K7CTip+tkonS6BrIDCG99zwItVTQdosbBOA549g3bcbmR917Jm4BRJ1BAey
         jNbzNAlPpUIJIR0HDc2N6om86EYJhkzLRuxs2rnPCbScy2wIU+/OOnPuLXN/NRURqhtA
         xuX0cz/pTRs+BcjtpNKO8giZyrKxzykAfksk8=
X-Forwarded-Encrypted: i=1; AL+hErEePk3/9T4ehVBpNqWSTTxHyGSJh82H7R+QzWkWLyWxB0+YcMZHJmuq1ItC4LLXNHCzycHYZlh0pspuhmI=@vger.kernel.org
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c513a420146mr2669856266b.3.1796062320440;
        Mon, 30 Nov 2026 10:12:00 -0800 (PST)
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id
 a640c23a62f3a-c513a420146mr2669852566b.3.1796062319952; Mon, 30 Nov 2026
 10:11:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120152830.699712-1-joe@dama.to> <awTL1hW4kH+lo8Vl@devvm20253.cco0.facebook.com>
In-Reply-To: <awTL1hW4kH+lo8Vl@devvm20253.cco0.facebook.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 30 Nov 2026 10:11:47 -0800
X-Gm-Features: Aa3M54phzN6bY-krOJ044oOaVNdRg8UPhNs-YrPzisl5HMCbhaNdd9SWMe-hK_w
Message-ID: <CACKFLik4WFi669cajW7e5d0rkLGEEZm404LVuN=6aAR_uH26oA@mail.gmail.com>
Subject: Re: [PATCH net v6 0/5] bnxt_en: Make RING FREE more robust
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, michael.chan@broadcom.com, pavan.chebbi@broadcom.com, 
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000009fa4ef066182582b"

--0000000000009fa4ef066182582b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 3:27=E2=80=AFPM Joe Damato <joe@dama.to> wrote:

> Sashiko's review of v6 raised a few questions that depend on how the firm=
ware
> behaves.
>
> 1. Patch 2: firmware ordering for RING_FREE
>
>    When the firmware writes the RING_FREE response (valid byte set),
>    has it already stopped all DMA for that TX/RX/AGG ring? Is the
>    only thing still in flight the completions?

Yes, DMA has stopped from the associated TX/RX/AGG rings.

>
>    Also, once the firmware answers RING_FREE for a completion ring, has
>    it stopped writing to that ring?

Yes, the HWRM_DONE completion has been written to the completion ring
and should be the last entry.  The only thing is that NAPI may not be
synchronized and may not have seen the HWRM_DONE yet if we only rely
on the polling of the RING_FREE response.  But in this case, I think
the interrupt is likely broken and we've waited for the entire FW
timeout already, so we proceed ahead.
>
>    If the response can be written before the ring is quiesced, patch 2
>    is wrong and I'll change it.
>
> 2. Patch 3: abandoned waits because of FW health
>
>    hwrm_wait_must_abort() gives up when the health register reports
>    not-healthy, and patch 3 counts that RING_FREE as stuck.

I think counting it as stuck is correct.  When FW is not healthy, it
may not have processed the RING_FREE at all.

>
>    I am going to guess no, but is there a health status that guarantees t=
he
>    firmware has discarded its ring state? If so, we could skip stopping
>    DMA in that case.
>
>    Sashiko suggests that an ifdown overlapping with a firmware reset woul=
d
>    need a rebind. That might be extremely rare and fine as-is, though.
>
> 3. Patch 5: Drop ?
>
>    Sashiko found a deadlock and RDMA restart races. I don't know what the
>    simplest fix to all of this would be.
>
>    Maybe it's better to drop patch 5 and let bnxt_re handle this in a
>    separate series?

I was hoping we could stop RDMA before disabling the device, but if it
is too complicated we can defer that.

>
> It would be really great to get the ring free failure path fixed so that =
FW
> isn't TX-ing memory the driver has released.
>
> If there's any guidance on the above that Broadcom can provide to help ge=
t
> this applied that would be very helpful.
>

Sorry for the late response.  I was on PTO last week.  Thanks.

--0000000000009fa4ef066182582b
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCs9PGs
XldisbpaS+4oFUUvRH6K+spjShNaolqS40plwjAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjExMzAxODEyMDBaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBTxZfBtkABXXxAGR354OMHbG9TOs01nbb7OklV7QU7
pBGcw/jbb84eIaRavubKY8ezjdTnCEfZcWz0UorWhK+p4On+1YeWOcBUEqcZiVFFiME1NtFNnj5O
xrwda0OMaYvErPTlJ/JH3Tykp2VctbAZjFhuJE/yHrNeHeb3QDk9GAxmb2Gxtex7lEl1o3K35+Bs
mx58qv/cv5QORUH5IRue9CCKKCnUxMT8uVdFRjc7YL9VBn6yVqHNM21LQYFqbCDdSdE8V81bd53r
I6edU+Nt63RE4mrwQkKAm4LQc6ggoYtePUw8x/VEIoPa77DlqtL9JH3vjxMPKxSIj2edy5eR
--0000000000009fa4ef066182582b--
