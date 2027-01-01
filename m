Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.239
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840726;
	b=jfK1vJmPAm3rKVT9Rpg95tISUew7sHO20w9LE6yl/zHwyIwuvJNEB75PwdK/DsVa6PHW
	 nHo2AUWdAGIr+SXgrRbpkSVQA4qZaG+S6NcDO0qfF1KEf1oyesFYK7L4PtbWFMB74x7hF
	 NLA0nYMit4MP6vGeU5/yCfjj7y9H5FWmAsPTr381bPjSO/W6t/hFgCReF2u7pUFXbGQfX
	 juzu6uiIFPBkm9/GUeL/t9NnoQwEunrHVFaNY0uPaRv+rSIx1Yot9VoTJHZ5wflbnH950
	 NzoJn75Ryn0F0bONnRAAp9ZLNNdtBzpl8KBXF2X5NjQrkiWSh6N6VXku+UMz++MMASA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840726;
	h=DMARC-Filter:DKIM-Signature:CBR:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
	b=4ReC7FXEOx6ibMqw5T4ILs9M9JIaFYFyv1TUa2FKnDvbOEudNF/KPE75hFTDjSdB4HoH
	 89x0G6ECdrEdPSBqEH2NyW8JICPacaZHbRoZR7mEwEwmfYmOsRehZyiHBbOjs3WQQBqbR
	 OVG6vZWyU8qUr64C+3JE4ZgtnI6FXpJPUl+oBILX6jGcAfm5HV/tB2dbT4KzOObMGGC3j
	 RpYNRkIM1ErkxTg/rOJYb+GIImfGLGoinSh10FcHms/gOyz69iyA6mBhMl4HL9voP//zu
	 4Spl5nbQ0u2LbWLEM+Pl+DTY7eMy+Qkq/C8taLjAFIo4StmkaVLKUBBXmhnpXxCrgyA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shibaura-it.ac.jp;
	spf=pass smtp.mailfrom=shibaura-it.ac.jp;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=D50mPT22;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b="bJb/IH6F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.239
Received: from maildeliv2d.shibaura-it.ac.jp (maildeliv2d.shibaura-it.ac.jp [202.18.120.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B0A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 21:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B0A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=D50mPT22;
	dkim=pass (1024-bit key, unprotected) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=bJb/IH6F
Authentication-Results: maildeliv2a.shibaura-it.ac.jp; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.197
ARC-Seal: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp; a=rsa-sha256;
	cv=pass; t=1798840724;
	b=N8P7b5FXOecY0CnsV+z6HeKf8JOXNE7b7ee2LoqehAD0JBiDGstMGgau+O0kY8ocEAPz
	 KRWbWx/47p5QIUEPxsf69PDuWXQtTyrCapRF9Ljl2PVx/+GSPuR2anDkKk5Eyiwn5/ICv
	 Y3IwG9WNNNSZpoEFOo9w2SN98gxrlSsaKk=
ARC-Message-Signature: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840724;
	h=DKIM-Signature:DKIM-Signature:MIME-Version:From:Date:Message-ID:
	 Subject:To;
	bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
	b=gvkU039qyMzI/ckRmnQLEJ/Wms+z/nMi4z1tk7IDZbZhy9ciMNZ8mM0pidc+rfigkyL+
	 f5W4OYnwan3HOW7AS7B6HAjP9oOhkYxSnbbc45FFwAPL4+BwfyWVYX+XPBJLfZ/YPT4aP
	 CS0Ub3xNnX3dwKhiktmjQ41tGBbZ4MJE4g=
ARC-Authentication-Results: i=2; maildeliv2a.shibaura-it.ac.jp; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.197
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=shibaura-it.ac.jp;
	s=shibaura-it.ac.jp; t=1798840723;
	bh=t4LsLaf9PlTmC0RJKxxpzVuJam6wyyAcmON4PjubYAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
	b=D50mPT22yiTJZT6cYYJbP7hzGEpjJLgxXAUAqp1hE+0MiwmzLrmVFt/GR/IP3fQPm
	 hlLbj8rtsyaj0eR757UZHXFONjzzzktnzrvpYIgmWoKoCvzt4+4yVLNr03xfrrgq9s
	 Erz7TvK7ey8/Q1wLUowWwPEk2bwyoQk+Pkxab/gE=
CBR: GWALL_O365
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by maildeliv2d.shibaura-it.ac.jp (Postfix) with ESMTP id E30055A00FF
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:58:43 +0900 (JST)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-59542d21b00so3878518b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 13:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798840722; cv=none;
        d=google.com; s=arc-20260327;
        b=Yk/Xv52CbuN60x2hEXD9fVIBfWwbfgSWzTPm177YAY+AC10Y2zOi/U4kEtYbOKWvCh
         q0oxo10IZ1lamahsCaz6iihDDiP04CvNqDtHP7FQZz7nooKNH6tLwozZc1b6utrh+hhA
         kIVHrF12yqcdWmjyw23az2n4M/ZTYIwgQsRHO2z/Xs30QslfAGFDdsbnLe//ex/dXFS5
         TDGtROBPYdo830Qrw7wJY+951/j5atMSWvrtGkvo/PDdpCh/EZ36wN3/HT7tMAneJsY1
         WhmuOLpTScP2nwGS6bsHUEtlXKgvZXUo4xr89TVsAvkHeLKvr+SCXTC9wuCQEMV69Mhb
         s/IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        fh=y5E6qkQjbB7sCLGTEPOj5tdelXHKQz+1HmrDsFhu3X8=;
        b=IEk7xzVVn6NWZx9VWAM4Ikx9LsJsplBjLVSWB3H4k8jjhDmrSYM27hRCq5Obr7sbDx
         5i/ke2yO/E03A9YSDGOjVC5s9BNdSLEOe8g9CDvWPeCAYjPke7mLR0fCf7lfiatYfcxh
         S9GvXOKoMT77DjuDmoJ/Kk8cf7oIa9Jb3EjlDi8faf2Nzs1A9LFdWoaurRMR60ZHlrKL
         wW4wduXFt0cw6wx7wuf3ZjifcDoWbd4ZlZQwShJzEWYJWojBfm3EfnCHlJTfp4RKWusT
         rSzU+oKYXMKhvtSObQX6iy4ZAG3LQbyeNapu4lTj+nPhc1BYvBjckGPwO5vOAQbh8znk
         gJag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=shibaura-it.ac.jp; s=google; t=1798840722; x=1799445522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        b=bJb/IH6Faobm1BjpXtvFJR/2rHCvlKYGKS1jp6lVyg3jH8LT3+5TMHsjcn3dbFZzBl
         Ce9MwvA8idnyu8h1bJFiMRvxHJZCa6MK1Hb7jtsZu39fTgB2UEJDm21pz9mwMrAe+Gtu
         cCIXcjEebNk//h8cnhrQ7Oic5D3u8ZyV7P7w8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840722; x=1799445522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        b=CZLOHYr1WDbWrsSWGt4RSipnHZnaNW3uOqcsmx9Ez60QUpQty8RtC9lTBnEBe3P/vu
         Xo+2EpJSRy9xPMPL+87JGL/UzK6gMOefCUtSp1Q36N01mddNXzkKZ2LDONtevAhV0xUs
         FJt6YDBe3oh+dgW8mACNYf9VevrOYk7YwApw9A4TlNHqMc8u+iZhuS9l30tjpFoGDxpk
         5RCfU+fPdazQOFXsjFPgs8EiKwBDqU/FnlO1diVx+QBr3TyrTVOYjX2TQVK4UGIXp+6l
         PeHhEqhp0tV+TqIBErVEovaWUEwzxEljlQKtmWww7wz3w/rqJqc4HFWv3NgAhy3UDRBW
         Wmlw==
X-Forwarded-Encrypted: i=1; AL+hErFi6HuSOKAytrbmfAM2hITLOmu5Hk9OyBGEWOa5rFcI6ULLRmhNsEeEpL/1AmZ6puBXlxYxar82L6nnQbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh2LeoNki/X64VfJCE747e57W6L2s4x32Fqqjpwdd3IHRJalzU
	r0uPxLdTS8XNq6GgICkNBy9tZXui6oIinZ6fIQNZzrr9ci+WYqbjzHHZeF54anNafyEf6uCwUOe
	kBR1Amb9FMNKafPfOZXAT/lnIeIdVkqEACEkFPPsR82n4GH8+Q/iVrEMMrDvZx7bjnvNFjkPeVo
	V0AJjgbnilTUnlWWckkmyAPbMBJWVK5TpELo6ZFAD/nhj3I2urSYXrDRUYrMdlSzU=
X-Gm-Gg: AZFdTZfGKO78rJeOkfrIpJZLc+6pY3yBLUJB4KbH3kaKWB3tk+7lBsUeLQgPhHhB3kW
	Iq80re5FtUff8pkoORkZNxMmYJUmCOxQGuMXkEnofFKPbm3Z3sBmqz0KjdKxGyRvcoDpEObLLsc
	smVMt2i1R1VVRTUE3aOQTcaEc4ZbBpl/JqmDj6t9L31sk5sBgRWEmH7sfMKkyKBpD2UmoUi4V9k
	g/3Cz3FC0waQkb7xnCM1gIhZNI=
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id 5614622812f47-5899c4bfaa4mr29055549b6e.21.1798840722394;
        Fri, 01 Jan 2027 13:58:42 -0800 (PST)
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id
 5614622812f47-5899c4bfaa4mr29055538b6e.21.1798840721936; Fri, 01 Jan 2027
 13:58:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
 <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
In-Reply-To: <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
From: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>
Date: Sat, 2 Jan 2027 06:58:31 +0900
X-Gm-Features: Aa3M54q8UrB0_a2_vMSkGN5G7dceHCmTj9f-CO1lQAGXdJkD4fOZwiKua8kLXvE
Message-ID: <CAO+_YLWjPWZxeNHw8t8cAcmd-R8YKW6ZxY94k36WLyd2k5Ftjw@mail.gmail.com>
Subject: Re: [PATCH] gen_compile_commands: Drop *.o from the help text
To: Randy Dunlap <rdunlap@infradead.org>
Cc: Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000003d3cec0664093e3c"

--0000000000003d3cec0664093e3c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Randy,

Thank you for pointing this out.

I apologize for omitting the actual patch in my previous email.
The intended change was as follows:

diff --git a/scripts/clang-tools/gen_compile_commands.py
b/scripts/clang-tools/gen_compile_commands.py
index 8d14b81..858a859 100644
--- a/scripts/clang-tools/gen_compile_commands.py
+++ b/scripts/clang-tools/gen_compile_commands.py
@@ -57,6 +57,6 @@ def parse_arguments():
     parser.add_argument('-a', '--ar', type=3Dstr, default=3D'llvm-ar',
help=3Dar_help)

     paths_help =3D ('directories to search or files to parse '
-                  '(files should be *.o, *.a, or modules.order). '
+                  '(files should be *.a or modules.order). '
                   'If nothing is specified, the current directory is searc=
hed')
     parser.add_argument('paths', type=3Dstr, nargs=3D'*', help=3Dpaths_hel=
p)

Best regards,
Tasuku Arai

2027=E5=B9=B41=E6=9C=882=E6=97=A5(=E5=9C=9F) 1:57 Randy Dunlap <rdunlap@inf=
radead.org>:
>
> Hi,
>
> On 1/1/27 2:20 AM, Tasuku, ARAI wrote:
> > Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
> > placed at the head") removed support for passing individual object
> > files, but the help text still lists *.o. Such paths are rejected
> > with "unknown file type".
> >
> > Update the help text to match the accepted inputs without changing
> > input processing or compilation database generation.
> >
> > ChatGPT assisted with the source and history review, reproduction
> > tests, and preparation of this change. Claude assisted in reviewing
> > the proposed fix.
> >
> > Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
> > placed at the head")
> > Reported-by: Omer Zalman <omerzalman42@gmail.com>
> > Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=3DShsG3BwVqx56-3F=
TXRARvFXVoXEJmj6Lg@mail.gmail.com/
> > Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
> > ---
> > Omer proposed restoring *.o support in the original report. This
> > patch instead corrects the help text, since support was removed
> > intentionally in the 2022 change.
> >
>
> Where is the patch? I dont' see it...
>
> --
> ~Randy
>

--0000000000003d3cec0664093e3c
Content-Type: text/plain; charset="US-ASCII"; name="gen_compile_commands_v2_body.txt"
Content-Disposition: attachment; filename="gen_compile_commands_v2_body.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mydjb4560>
X-Attachment-Id: f_mydjb4560

Q29tbWl0IDMyMTY0ODQ1NTA2MSAoImtidWlsZDogdXNlIG9iai15IGluc3RlYWQgZXh0cmEteSBm
b3Igb2JqZWN0cwpwbGFjZWQgYXQgdGhlIGhlYWQiKSByZW1vdmVkIHN1cHBvcnQgZm9yIHBhc3Np
bmcgaW5kaXZpZHVhbCBvYmplY3QKZmlsZXMsIGJ1dCB0aGUgaGVscCB0ZXh0IHN0aWxsIGxpc3Rz
ICouby4gU3VjaCBwYXRocyBhcmUgcmVqZWN0ZWQKd2l0aCAidW5rbm93biBmaWxlIHR5cGUiLgoK
VXBkYXRlIHRoZSBoZWxwIHRleHQgdG8gbWF0Y2ggdGhlIGFjY2VwdGVkIGlucHV0cyB3aXRob3V0
IGNoYW5naW5nCmlucHV0IHByb2Nlc3Npbmcgb3IgY29tcGlsYXRpb24gZGF0YWJhc2UgZ2VuZXJh
dGlvbi4KCkNoYXRHUFQgYXNzaXN0ZWQgd2l0aCB0aGUgc291cmNlIGFuZCBoaXN0b3J5IHJldmll
dywgcmVwcm9kdWN0aW9uCnRlc3RzLCBhbmQgcHJlcGFyYXRpb24gb2YgdGhpcyBjaGFuZ2UuIENs
YXVkZSBhc3Npc3RlZCBpbiByZXZpZXdpbmcKdGhlIHByb3Bvc2VkIGZpeC4KCkZpeGVzOiAzMjE2
NDg0NTUwNjEgKCJrYnVpbGQ6IHVzZSBvYmoteSBpbnN0ZWFkIGV4dHJhLXkgZm9yIG9iamVjdHMg
cGxhY2VkIGF0IHRoZSBoZWFkIikKUmVwb3J0ZWQtYnk6IE9tZXIgWmFsbWFuIDxvbWVyemFsbWFu
NDJAZ21haWwuY29tPgpDbG9zZXM6IGh0dHBzOi8vbGttbC5pdS5lZHUvMjYwOS4zLzEwODY3Lmh0
bWwKU2lnbmVkLW9mZi1ieTogVGFzdWt1IEFyYWkgPG1mMjAwMDVAc2hpYmF1cmEtaXQuYWMuanA+
Ci0tLQp2MjogSW5jbHVkZSB0aGUgYWN0dWFsIGRpZmYgb21pdHRlZCBmcm9tIHYxIGFuZCBjb3Jy
ZWN0IHRoZSBzaWduLW9mZgogICAgZm9ybWF0dGluZy4gVGhhbmtzIHRvIFJhbmR5IER1bmxhcCBm
b3IgcG9pbnRpbmcgb3V0IHRoZSBvbWlzc2lvbi4KCk9tZXIgcHJvcG9zZWQgcmVzdG9yaW5nICou
byBzdXBwb3J0IGluIHRoZSBvcmlnaW5hbCByZXBvcnQuIFRoaXMKcGF0Y2ggaW5zdGVhZCBjb3Jy
ZWN0cyB0aGUgaGVscCB0ZXh0LCBzaW5jZSBzdXBwb3J0IHdhcyByZW1vdmVkCmludGVudGlvbmFs
bHkgaW4gdGhlIDIwMjIgY2hhbmdlLgoKIHNjcmlwdHMvY2xhbmctdG9vbHMvZ2VuX2NvbXBpbGVf
Y29tbWFuZHMucHkgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9zY3JpcHRzL2NsYW5nLXRvb2xzL2dlbl9jb21waWxlX2Nv
bW1hbmRzLnB5IGIvc2NyaXB0cy9jbGFuZy10b29scy9nZW5fY29tcGlsZV9jb21tYW5kcy5weQpp
bmRleCA4ZDE0YjgxLi44NThhODU5IDEwMDY0NAotLS0gYS9zY3JpcHRzL2NsYW5nLXRvb2xzL2dl
bl9jb21waWxlX2NvbW1hbmRzLnB5CisrKyBiL3NjcmlwdHMvY2xhbmctdG9vbHMvZ2VuX2NvbXBp
bGVfY29tbWFuZHMucHkKQEAgLTU3LDcgKzU3LDcgQEAgZGVmIHBhcnNlX2FyZ3VtZW50cygpOgog
ICAgIHBhcnNlci5hZGRfYXJndW1lbnQoJy1hJywgJy0tYXInLCB0eXBlPXN0ciwgZGVmYXVsdD0n
bGx2bS1hcicsIGhlbHA9YXJfaGVscCkKIAogICAgIHBhdGhzX2hlbHAgPSAoJ2RpcmVjdG9yaWVz
IHRvIHNlYXJjaCBvciBmaWxlcyB0byBwYXJzZSAnCi0gICAgICAgICAgICAgICAgICAnKGZpbGVz
IHNob3VsZCBiZSAqLm8sICouYSwgb3IgbW9kdWxlcy5vcmRlcikuICcKKyAgICAgICAgICAgICAg
ICAgICcoZmlsZXMgc2hvdWxkIGJlICouYSBvciBtb2R1bGVzLm9yZGVyKS4gJwogICAgICAgICAg
ICAgICAgICAgJ0lmIG5vdGhpbmcgaXMgc3BlY2lmaWVkLCB0aGUgY3VycmVudCBkaXJlY3Rvcnkg
aXMgc2VhcmNoZWQnKQogICAgIHBhcnNlci5hZGRfYXJndW1lbnQoJ3BhdGhzJywgdHlwZT1zdHIs
IG5hcmdzPScqJywgaGVscD1wYXRoc19oZWxwKQogCg==
--0000000000003d3cec0664093e3c--
