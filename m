Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407039;
	b=Q4AEqcANSWh83wpXoLeY7qLZOwBPzqRw2nzGiUXTa/LitQ4sIjM8hm5/HujEGl8aysmW
	 enGOPMrxFXvAm8nfMeOA1Au2MKJYgaEblitACB4v5TwYVqv8aYgie8yDnb3iyCpbJICE1
	 aaHAEBkGofnxyjUGw7UD8/x7FA8UuEvkErjzgsP8ewHerOejx+7CjQumpW/0t68veKywP
	 ALyQMZIKFUBK8Zba3pOYJ0WuJhIb3266EFpos4/Q4ge5UUm3okPRe5NtOKHtJpNj79rsJ
	 i3Gb6Xqe0Upsq3XfuuqUa2n3U3ITC6aJq/O29/EMvMFSjjYwP6RqbiZpp/jjQ/RF7Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Wl+dkHw5r0nJxb0IYB5n93UFvZOu1hwE+aY75aYxATU=;
	b=gSTiUJnxf4q9tZ92O4VsRTo6gRMbLGGzX5/hu8YsDp4BKY2aKEKrwkg7N1txAG1Bda1h
	 /i6XSdTbLwwtNmNDLm0jeWNwRmaz6RLXaa+ZIut/if1wYThTQFxo2WL6SjcFfGe2PI4uT
	 EApsN41Pv4t2Ph2qnfcPDUF0j5TOoEHGoqE0p0O4q4uXJPZoJZWDCheodFPsprN3TbY5o
	 Dpu4u4y0U/Hya0tyUq+pPbHxipWt+/lmMkULZ+75xkq/7H4vgUrHqZGFNNj0RExTXiynO
	 aGjCsHbMDpjtWvFKKLUZA1eOKkUMAUTeWJ4l/iOk4ZcZLnfUmIAfhahqy/JXDw8Ndag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdkHuegN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858F4606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdkHuegN
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9217fbf97fbso12989836d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:57:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796407038; cv=none;
        d=google.com; s=arc-20260327;
        b=h1New9QOBy38I3ZOtd/atbnsHZUQLKwKDb4UUP350z+VZY76Qf8j92sLpOzjxzhfF8
         wyFIH/8LR/tnxLvjvvdSyNtf9Vr+B0dvxGp+JWerHTMG00US7MadATCbBNaYb6+T/SdF
         w+zhaPeHrk7+m8F7Divam5eHqDFe05GqLtI/vFEtuIR4PZ5yRIzKARKSGH2z288W/Ayq
         1MHxLe8Gbrb4oiCa0BwvI0rs0m69Uswna5Cn5STg5CgThHp6u3B0qneOVw6BNUt28YIo
         6w7j1H7bW6xgZu8ihplr8DW9JZtcu9c3ZNR2n8teQR8DubuDSL6wy3ZP4+PZowegmuwQ
         1nWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Wl+dkHw5r0nJxb0IYB5n93UFvZOu1hwE+aY75aYxATU=;
        fh=eB7YJYcdFgpbej11OvrjA7bDVqi1Ajpd9xsOD/t410w=;
        b=G7ihZyPRVhXXmpzKWcoyHSZviTq2fM2Jl7hpDrsyAEPiHf3L2JkBJCmC6e7evLC1ez
         Z9vP3m535d0j2Ql6uMMRO+lrfr72O5zYLp8Iy43k5KTwJI0YhR2GnsY8JTmycQaMlGuB
         jRBzlc82FKKVXUOQ4/CTRU/3npPLiyHofUdjLSXV/DwJpy7VbAA/0wjKxyiUZdM1wr2C
         QVcakdJMef0+yMNmxbdOIY9GJKL/xjvF80pFF5PRZNrEohdbqup1ZPopatrYitZSHloW
         LcELmqPNp1c5/nT6u/luLmNwtIM0lySkJ+2NEqc2q/q3by+RyrYLpD10yh3HOfLAxBR8
         NwWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407038; x=1797011838; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wl+dkHw5r0nJxb0IYB5n93UFvZOu1hwE+aY75aYxATU=;
        b=zdkHuegNUUj80ILQ+dqniwRNNrRkhBt6YTcTVIw3KeeDLFQRBgUR2ggIplqo0RKzQ5
         AWFSRtaHXk1OD5NOBPNvMa+v6v1E9JT27n27Ay+vje+5TxhNKQFxoUgO+oW5Mqs6iFki
         VwQ9DmzurNRmO/B5QYf3ptD0gw51zBi55fEtM6SVL0fJNl8jkX3AfNJFOwM/sO7Ury2b
         WLmuJL1VYPudOhA+6Gi674Oq65JMGt5m03tk9TBF6CcltwHHqc7N8qOuZJ82KHBQn6h6
         zPDjuS0dIxtOHyxEvM1GwvjzhO2ASD2cZbFBl6pMQI6DcnbB0QBfsRFln6qmhFr7E8Qj
         dNLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407038; x=1797011838;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Wl+dkHw5r0nJxb0IYB5n93UFvZOu1hwE+aY75aYxATU=;
        b=nXrX0M4vxZONbgC+lu83MKG/lRN71008xWsxsM9Xu8Xh7dD5v6N43JBSnsPXBOcQNv
         OwovUmWBx32T5Um0AFz+zuRgqZysCp/wiXxnLx1FAGRVtEEra3alfPcPVug+ZEqE48K8
         gNAae6doR1gu6bGKNpFsuI1UiUe7cXxtkren1Z+PTdJ1BTZJrnj3qL9B5Wg1MoQVyFCQ
         8+EuUxa6eYmUj1QAyNFSdnv466LufxlE8TQoEcLv0YzT+rMDPzI25/r8BNo3FmGflrHe
         /UUCRe7TDrqNVIKWbMIo6W5XCYQ2cEgzQHinkwgvyKSoRZk0/eKcUFQacANVa8ahZyJj
         SVWg==
X-Forwarded-Encrypted: i=1; AL+hErEiTfbe6rw1OHr9pd57puhwspVra8wRv1bLRBUrtf2HvY3h6aJfzaH34cJuou3+JIFem2FiVF+bote++V4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9/oyLesmNazdaSAeUNMkvkUJQIW8guHMqk8t3/dH7rGYDqUxu
	UiqF/Cnfy3WsFK+Hd178Z27V4xPr6GLbD4ejwM6tiMI68YUCH8FUTftzsZxpc0Rl3jIQZsQkTKE
	56cVfD01B4vxdIaAxYLI2iO9wx2SLEJM=
X-Gm-Gg: AZFdTZe/tj55cZ4ivQzRzZGjPA2hNi+wz0jpln4+WZPP61CO47DkZHU80xCbOSo6M5A
	MggSqz6rjQhRP4DXCBVaVDi1JoqtbUswjgIizH1XXLPFzmo4YavThc8k08k0an7E5NZ0w7LhcQv
	VglopaalNuZmcGYnV/Azd50nXpZ5xhc+4mE17LeXOq+xl6LJyIayo36tbOD7b82UTwPJx/qnlKt
	/B7s8h4Eq9erHRJcIAQkTzt8v7firULDH5MdktJWtiebNvHBj20Rhf8FXbPlwglBgUAXrkUNQEp
	4WWD/YQHtx0EskdraknrYmnvC5UVPVDyODpoRv6d5RuGk8ZzWtnCt5a0K3Fr9OHFhBdv6drfwrj
	9WPPF5PHWOjAlobzM0ycsnqr9WVrnbPM/CPODbkObWRbmcvY1G4EHa+6Umu3Epb0OvPnBPOIkmt
	LOupQoqQHUN0uD3qciTAiZy7qsNIRoorGcBwoDv+oiXTXAtCJtvDBYZDSfCNJ0BhYQJYaWZeDnF
	r8m+vN4+yhdITh4IUq0DKS/eTCHonVyxKL2Myw=
X-Received: by 2002:a05:6214:5090:b0:921:200f:c7e with SMTP id
 6a1803df08f44-921e244f3d3mr43671046d6.12.1796407038302; Fri, 04 Dec 2026
 09:57:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5q2m6Ziu5rOw57at?= <karaoxiz@gmail.com>
Date: Sat, 5 Dec 2026 00:57:04 +0700
X-Gm-Features: Aa3M54rSm_AyYhgfJNI1MTFd4KWqPnyZ-WNxbF2Sp3d7udhbefvvFxfjxAQGJ80
Message-ID: <CABTfK2qtKc3nBbuCizskN60=7k+TvbTCNbQ_XS2bEab6BAfKUQ@mail.gmail.com>
Subject: [PATCH 1/5] auxdisplay: line-display: fix memory leak on attach error
To: andy@kernel.org, geert@linux-m68k.org
Cc: robin@protonic.nl, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000647a030661d29bef"

--000000000000647a030661d29bef
Content-Type: text/plain; charset="UTF-8"



--000000000000647a030661d29bef
Content-Type: application/octet-stream; 
	name="0001-auxdisplay-line-display-fix-memory-leak-on-attach-er.patch"
Content-Disposition: attachment; 
	filename="0001-auxdisplay-line-display-fix-memory-leak-on-attach-er.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9acxbt0>
X-Attachment-Id: f_mx9acxbt0

RGF0ZTogRnJpLCA0IERlYyAyMDI2IDE3OjEzOjQzICswMDAwClN1YmplY3Q6IFtQQVRDSCAxLzVd
IGF1eGRpc3BsYXk6IGxpbmUtZGlzcGxheTogZml4IG1lbW9yeSBsZWFrIG9uIGF0dGFjaCBlcnJv
cgogcGF0aHMKTUlNRS1WZXJzaW9uOiAxLjAKQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFy
c2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5jb2Rpbmc6IDhiaXQKVG86IEFuZHkgU2hldmNo
ZW5rbyA8YW5keUBrZXJuZWwub3JnPiwKICAgIEdlZXJ0IFV5dHRlcmhvZXZlbiA8Z2VlcnRAbGlu
dXgtbTY4ay5vcmc+CkNjOiBSb2JpbiB2YW4gZGVyIEdyYWNodCA8cm9iaW5AcHJvdG9uaWMubmw+
LAogICAgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZwoKbGluZWRpc3BfYXR0YWNoKCkgZnJl
ZXMgbGluZWRpc3AtPmJ1ZiBvbiBpdHMgZXJyb3IgcGF0aHMsIGJ1dCBub3QKbGluZWRpc3AtPm1h
cCwgd2hpY2ggbGluZWRpc3BfaW5pdF9tYXAoKSBhbGxvY2F0ZWQsIG5vciBsaW5lZGlzcC0+bWVz
c2FnZSwKd2hpY2ggbGluZWRpc3BfZGlzcGxheSgpIGFsbG9jYXRlZC4gQm90aCBhcmUgbGVha2Vk
IGlmIGNyZWF0ZV9hdHRhY2htZW50KCksCmxpbmVkaXNwX2Rpc3BsYXkoKSBvciBkZXZpY2VfYWRk
X2dyb3VwcygpIGZhaWxzIGFmdGVyIHRob3NlIGFsbG9jYXRpb25zLAp3aGlsZSBsaW5lZGlzcF9k
ZXRhY2goKSBmcmVlcyBhbGwgdGhyZWUgb24gdGhlIG5vcm1hbCBwYXRoLgoKRnJlZSBhbGwgdGhy
ZWUgYW5kIGNsZWFyIHRoZSBwb2ludGVycywgc28gdGhhdCBhIGNhbGxlciB3aGljaCBpZ25vcmVz
IHRoZQplcnJvciBhbmQgc3RpbGwgZW5kcyB1cCBpbiBsaW5lZGlzcF9kZXRhY2goKSBjYW5ub3Qg
ZnJlZSB0aGVtIGFnYWluLgpGaXhlczogM2JhNWM3OGZlN2M1ICgiYXV4ZGlzcGxheTogbGluZWRp
c3A6IHN1cHBvcnQgYXR0cmlidXRlIGF0dGFjaG1lbnQgdG8gYXV4ZGlzcGxheSBkZXZpY2VzIikK
ClNpZ25lZC1vZmYtYnk6IOatpumYruazsOe2rSA8a2FyYW96aXhAZ21haWwuY29tPgotLS0KIGRy
aXZlcnMvYXV4ZGlzcGxheS9saW5lLWRpc3BsYXkuYyB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2F1eGRpc3BsYXkvbGluZS1k
aXNwbGF5LmMgYi9kcml2ZXJzL2F1eGRpc3BsYXkvbGluZS1kaXNwbGF5LmMKaW5kZXggOTE1ZWI1
Y2Q5NmIyLi4wMGM0ZTk0MmI2NWEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYXV4ZGlzcGxheS9saW5l
LWRpc3BsYXkuYworKysgYi9kcml2ZXJzL2F1eGRpc3BsYXkvbGluZS1kaXNwbGF5LmMKQEAgLTQ3
Nyw4ICs0NzcsMTMgQEAgaW50IGxpbmVkaXNwX2F0dGFjaChzdHJ1Y3QgbGluZWRpc3AgKmxpbmVk
aXNwLCBzdHJ1Y3QgZGV2aWNlICpkZXYsCiAJZGVsZXRlX2F0dGFjaG1lbnQoZGV2LCB0cnVlKTsK
IG91dF9kZWxfdGltZXI6CiAJdGltZXJfZGVsZXRlX3N5bmMoJmxpbmVkaXNwLT50aW1lcik7CisJ
a2ZyZWUobGluZWRpc3AtPm1lc3NhZ2UpOworCWxpbmVkaXNwLT5tZXNzYWdlID0gTlVMTDsKKwlr
ZnJlZShsaW5lZGlzcC0+bWFwKTsKKwlsaW5lZGlzcC0+bWFwID0gTlVMTDsKIG91dF9mcmVlX2J1
ZjoKIAlrZnJlZShsaW5lZGlzcC0+YnVmKTsKKwlsaW5lZGlzcC0+YnVmID0gTlVMTDsKIAlyZXR1
cm4gZXJyOwogfQogRVhQT1JUX1NZTUJPTF9OU19HUEwobGluZWRpc3BfYXR0YWNoLCAiTElORURJ
U1AiKTsK
--000000000000647a030661d29bef--
