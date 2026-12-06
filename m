Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796518021;
	b=jdld6yQULWKYMCxpyOvI96CjnjCj9qIp4yVxJEjo4Tr8vfVOpo7w6SsyG557QheCQknF
	 Cp2gf+TyqopDPxLN+Dx18iY+NOdpgG67HTnrtAhkTyLjkqEdm0gBPCmFc+6f09RQfZXsk
	 oyNN6ZjwYGjUEqE+m2M2jokD38e/6Ni3/dmoyp3Gw15NEyLwwxTFtmHqLsPHqd6qtb2yW
	 3vnmu4ywjex649rAJKbVUDGKM5tCdpGBp2qQDGUZ1AJVhS9cLAHQVknk06HwfKrUuJQ5z
	 5p/9ubBoePnw8yYxTXyUAL2SU8Fe9Z/knGf7aoSvVKx3JXCvOonlpPP4jC24XLMnb5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
	b=E/OpKI2Gc5oN0+akKpBTwXr48DcPM/wbneaJWR+S+sQ87tl21pR70Epe4Lo3HGisVJ1z
	 5oDvlBbOy+c5dtrT5nfYj/rmEOUBRSkW6q1qZsjPd6lHZsLaQ2+JJ/HLjxkpA+1PLuOl9
	 QBOBM0Rhvn4RNBc6j0ywIYVyxnu5SOfM57Xb7a0y2eLgfJqVfEgWg1Djl/NPiVVUI539v
	 2t6pYrCF+YqdqI3C/Elu/0O82ZsIZFRYipyCh2/6+LShjwi3NFXRGAkYZjzADxfvO03s5
	 n3In3UdvgjxiU+VLGWzDB0DRz9lFnqGVWj9nU9K0unYyd+lKvZqo/BLBhI9nKrSaSFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=Q06W71Ta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54E0606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=Q06W71Ta
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677d35fd1d2so2154096d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:47:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796518020; cv=none;
        d=google.com; s=arc-20260327;
        b=aVwqPilUMYoDvYhkaKDqCdC0pjSwlwXNTnTVUn1nsK6ulzAdxdr24nFqWZpe4NfnQp
         QYHCAKOEYzmyhB6dKCvjY59MNFvAF2GkOViJFamnhB3VTPZA0YhEvuKG5ZFe4zLIN+mH
         SZ+aStabXgHrc9Mu7Z/HKHL9W45T60KoYd4s0nVxcKnh+xDBLtnyygP4x6AFQK/u7A70
         VfQscRIdH18kw76vYE/0Fj+HhNGqELXOJfpV9917h5QSDyKStQKo64nZssNpzYDpQEMd
         HvAmU4IuAmHx9/ccZqfqgxIElug+MVEHFYwuDZH0sQKArv0iMCfYtGnRdlGNKL9cqnis
         JCSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        fh=jGXkKNam9Ud0AfkRqBZ1/XWc5YsWGX4a2f/0Q1D+dho=;
        b=D+Bj6/nOj7jBiwesQT8G30IV/46ew3ET0aqfpYVRJ5DpJFQ8W+G6fxMpOFqYCNh8Av
         igcHbfFifJU1gCYn+5FTWmCfBzTnBxZZfjwCV2CS2A2EPUTEJyOK9nU89peyf3xwzXyN
         1jlX1pGtCEzn7QZAzOrPmfRtCz74z+u+/NmVLf54aYhPXCk9T8GLvvuCWiH39piwW6B3
         lDNdt0Za62QPLdARHo25Hc0aYooF9HgSbPaxQqqwjZFbjUIf4cUdYHcKw9ag0GPp8Fit
         26cWjH6q7lXT4nOcWpEqT+sdm3yxIYCluZIrrsN6qMCKxGGl7QtBBZ8gZIFsDApji/vd
         IfHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796518020; x=1797122820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        b=Q06W71Tak2cPxuj0mZcTfmtvqm4HxIs+ufnhxHj6u35OaX0ldieFALQ1234RoL06Ev
         7Ti/oLQ6lms7af5KQ735w+tFrBx1GZ32DydnuRcVmNTfS4vUmO6PaSg6bysTly9Fz1Fc
         mUCXxx7F27aozmvaemtc3wiAP13hs1scuU0PfHHlaKLAOkPLrXqAN3DkP0EGiw5sKXWm
         KAsHlC/Lpej3cSrhzsnzw5DGWjGx/Zc4SlLiLP16Igq/vHtbPvZOXoziw7Bb4Jn9z6BQ
         PaPbV+/Q+68vmSRCN91+Ue5dKcbj8fB+BpxNhhzNbce8WclS1j3qgALTgR9JOe8g1mJ8
         sQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518020; x=1797122820;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        b=Z6wK5JfiY1nYrNmwNhIOEOg5RPbzG3TURsjOHtsZSfG7Zwih7X5DWh01OE/FYnLieo
         nyB2fWQedOfXlfVodPIyFk/RGNFiv8B610g+8fLqGmSGkG2XPBnkKWfzXBlLldx9vYdB
         +Nea3WO4pR8rKH2zgOFbV0NrcK6mKqNNw4y588uNhazkkP0SUgTahZBpIWfmvCQghLih
         XcDHetMBw6iMgNC3yVdwopcO5ycc+1H7hhonxIenFt2jSUzcl64NV2DrMDhaV4rjIspf
         rqzI9xibsJ4fIVw7KP+6p9vUK+bPNdKB61ex4r9T2E7vHDTmgcs7wn/u/rzF92t0ebTd
         Ky4Q==
X-Forwarded-Encrypted: i=1; AL+hErGSVe25DF5SJrJjCC48huZUF86y7e6K/xFm4gdJCFwwqvM4f4AYjW47Hm5TXH7iuThsFrOCRuy3ezxe2jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWOAkWjNLaYA1CX2uOb/fj0kKIB6Ln+xl4n6+juqMZdvt03GOV
	ggHPYluJbZa38dL4SxZ1RyvlEztbmgDjbq6Irzg3jUWHGkmubW5MImUkDXhhq2sahWGGUqgiIFu
	WKROnEPrkOcJssJoq3KYjr2jdBQNipL7PHh0MuC6kIv6DEJvViJoVJGvv8qGJcg==
X-Gm-Gg: AZFdTZeVyez82UYXNYGI9s7RqxXXEFUe0C0k5CLsDThNdKrG2ECdaJjWgw7IVAEN82C
	CNpsfWTYuQAvktySExa4HBQF0jGCb8DH+LUZn6FlPtI7NpOslaJml/XVKftKm4+7P/n3+BrEGAP
	wq5n6YkEJZDxlPW+8DBW77o/2iDfZKgeivNeXwBxiN/l+AHk3ZRoWJdFhcQY+uwQ5vF972G73Bt
	uKK+Jvxe/aK6kcvMJGyVd1uhahSsfg6v1i/2IM+pDlvrxAuNq2W6Liz1+kBLfeTklFjpOlVbCsV
	FE6loCFsI1px+Ts4zXsS06GC6JkJkzJjr3ITsLDmdId/OH//1krkC8tJ6shKIBdDn8A7AXKRcC1
	VXQIzBCG8iaAWkU2Rvd25ofoZorrlUpxmpQhRdRqwMcN4SNgDKQznxtTT0evcn0ntY9cwLWngLV
	L+YVGCWjH6c1naeCa0
X-Received: by 2002:a05:690e:a47:b0:67d:ab75:a921 with SMTP id
 956f58d0204a3-67f6ec7b2e7mr2623593d50.34.1796518019821; Sat, 05 Dec 2026
 16:46:59 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 16:46:59 -0800
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 16:46:59 -0800
X-Gm-Features: Aa3M54qeGJmRGC_N2ElAygu9XNKl-q26pS9r5tdZI0p_oi2BgDblRjspBeUT6BA
Message-ID: <CADaX-_YCryTykEXffhL7oN7OGN2KfzpapuqvPBRQrscyFzUHww@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Ignat Korchagin <ignat@linux.win>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>, Bruno Meneguele <bmeneg@redhat.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The bug this patch fixes is a kernel stack overflow, not only a wrong
digest, so I would like to see it merged and sent to stable soon.

With signed attributes and an ML-DSA signer, pkcs7_get_digest() returns
the whole attribute set and its length. IMA copies that into a 201-byte
stack buffer in ima_eventdigest_init_common(). The length comes from
the file, and no key is needed because the measurement is taken before
the signature is checked. I reproduced it on v7.3.7 and on mainline
0fbf78feb38a (7.4-rc5). With v2 applied the overflow is gone on both.

I also have an IMA-side bound, below. A reproducer is available to
maintainers on request.

Details
-------

Affected: v7.0 and later (f3eccecd782d "pkcs7: Allow the signing algo to
do whatever digestion it wants itself"). Tested: v7.3.7 and
0fbf78feb38a (7.4-rc5), ARCH=3Dum, GCC 13.3, KASAN. Not affected: 6.18 and =
older.

Path: finit_module() or kexec_file_load() of a file with an appended
PKCS#7 signature -> ima_read_modsig() -> ima_collect_modsig() ->
pkcs7_get_digest() -> pkcs7_digest(), which for algo_takes_data with
authattrs sets sig->m_size =3D sinfo->authattrs_len
(crypto/asymmetric_keys/pkcs7_verify.c:118). m_free is true, so
pkcs7_get_digest() returns it. ima_collect_modsig() stores the size
unchecked (security/integrity/ima/ima_modsig.c:115) and
ima_eventdigest_init_common() does

	memcpy(buffer + offset, digest, digestsize);

into u8 buffer[201] (security/integrity/ima/ima_template_lib.c:322).
Unknown attribute types are accepted, so the set can be any length.

Needs: CONFIG_IMA_APPRAISE_MODSIG=3Dy, an appraise rule with
appraise_type=3Dimasig|modsig and a measure rule with a d-modsig template
for the same hook, for example "ima_policy=3Dtcb|secure_boot
ima_template=3Dima-modsig" on the command line (the module path is what I
ran). The powerpc secure and trusted boot arch policy has the same pair
for KEXEC_KERNEL_CHECK, and for MODULE_CHECK when CONFIG_MODULE_SIG is
off; I have not run powerpc. The caller needs CAP_SYS_MODULE or
CAP_SYS_BOOT, so this only crosses a boundary where IMA appraisal or
lockdown is what stops root from running its own kernel code.

KASAN (0fbf78feb38a (7.4-rc5), 702 bytes of signed attributes):

  BUG: KASAN: stack-out-of-bounds in ima_eventdigest_init_common+0x1c2/0x25=
b
  Write of size 702 at addr 00000000610af408 by task init/1
   ima_eventdigest_init_common+0x1c2/0x25b
   ima_eventdigest_modsig_init+0x126/0x151
   ima_alloc_init_template+0x1fb/0x298
   ima_store_measurement+0x169/0x22c
   ima_post_read_file+0x179/0x19b
  [48, 249) 'buffer'

Not tested: a non-UML x86_64 or a powerpc kernel, kexec_file_load(),
and builds with FORTIFY_SOURCE or a stack protector.

Proposed follow-up (can be sent as a proper patch)
--------------------------------------------------

ima: do not trust the digest size returned by pkcs7_get_digest()

--- a/security/integrity/ima/ima_modsig.c
+++ b/security/integrity/ima/ima_modsig.c
@@ -114,6 +114,19 @@ void ima_collect_modsig(struct modsig *modsig,
const void *buf, loff_t size)
 	/* Ask the PKCS7 code to calculate the file hash. */
 	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 			      &modsig->digest_size, &modsig->hash_algo);
+
+	/*
+	 * The 'd-modsig' template field and the blacklist check expect a real
+	 * digest.  Do not trust the size reported by the PKCS#7 code: drop
+	 * anything that is not exactly one digest of the reported algorithm.
+	 */
+	if (rc || modsig->hash_algo >=3D HASH_ALGO__LAST ||
+	    modsig->digest_size !=3D hash_digest_size[modsig->hash_algo]) {
+		pr_notice_once("modsig digest unavailable or malformed\n");
+		modsig->digest =3D NULL;
+		modsig->digest_size =3D 0;
+		modsig->hash_algo =3D HASH_ALGO__LAST;
+	}
 }

This closes the overflow on its own and keeps IMA safe whatever
pkcs7_get_digest() returns in future, including after Bruno's RFC.

Found with the help of Mythos 5.2 (AI-assisted code analysis); every
claim, the PoC and the patch were verified by hand on real builds.

Gy=C3=B6rgy Bolyki, Magrathean UK Ltd
