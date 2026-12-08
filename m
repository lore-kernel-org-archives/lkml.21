Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730235;
	b=L9Icrj5bXKoafEC24ueSXf7fcBjmssEHcsXNBkAnI64OQCkWMZvep4mIoIjjlMzSELPv
	 SS95SeMg9PwD1vz3q017tljIQVEkADXwLXjfxecpEJNudq24/44nql9WEChzvyvU494+W
	 kp3BC6burd/Br8OY1WbFDhhuAqAGRkrOsbo8WXOHu3PfvJMkoMUQglL/GE7SRpNUHZWaU
	 OftuBMtbshoOl8o2hZBKsVjMcAnrEdNUOdwgNNcS55K99V57556+E7+WBmiKT20d+zDnA
	 KE97pINlxcU40dRtMDMIx3qFkCUr3Tquf0STGbF4A+0unb6yqjnglFRtESAjAMVgB0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
	b=5VqYahS744GbBzh694+/6XjqLtMeowT/71CGWiZvf71oMHoK7ul3nSwqV8y/R2p/m75r
	 UwI5Y8VkKi3J1md09uAS8k3VBzI6aiZTl84/hPaETlZQlinFlYvjfp47RXqxnkqoQ0lki
	 RLDZxCTMy4z7SB2cooVi/5yu1L3PXyRMEJLkukZQJRuIoSNbygojWxZ/5dYFx7sjsLaWA
	 3bNwKXopodGUcLrNHz4DOAnP+k2MLM4eZAPQsYbJFWigqzaEO0lbiMxuDOdBjHPNpIGr1
	 XLtKSqPIW8pujnwV5ivi/VgokLhfCQjQ//XpY8gFsXE3dpxeoFCDEb3wz3rhUyhvzjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fB7y3boM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C22D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C22D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fB7y3boM
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49d611f6938so221806f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796730233; cv=none;
        d=google.com; s=arc-20260327;
        b=RkoGH+mCHkT32LWYQoHVhvlFWIfct8BJ98G4rKKNL6vbvfooYZxzUOsZ4sgzhNDJ16
         lyjfAmWAwVeyeZud/3IbiiagytMG6qS81qPflPwGXrdVN3vMffcNXe4TepH1t3al6NoT
         Lpm5zrZgTxEB2aLcwpyI0IlVJRVwI1lnCjWLbr96jxsYYVYAyzQoI0/3HtWbRvsrnMAl
         kFuAMnw7lPxyCrQulNI/6oKQfu5fZGoGbcVhUpAef8qkYkOlRyVhEwfoz6M/TdMSXQO9
         05c5j4oO3VW2mhTbK5CK8Do/cWVy1CyZ8F9S9lHBKfWlEBlF32HKjnCHCkxIMFnj88tT
         5dNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
        fh=hPBX4WSnLtCZH9xZ3hPRM3hjEVVvCGNDQZxIgvA4DSo=;
        b=A4V6+5BcJImquO/g7/JUHGJyGbKO5P4l7/EK3wtf6ZDA9toPXGKp26LFx0XEqCm6lN
         lC7D7zRhixuAzu7cmmMUOb4Gap4tT7IS6QJTIEko6ZLWZXf++dXw9WAxL/CUdHJVjNYA
         qtm0jHKONGdbxDS3cfvX9LtkorWFoHMghEXqIETPda+jlbjkupmBi4wxNAQ7nmGUtjOJ
         wOt+3yFiqgTopBLt1sX2o77plPoXuZVEDoVRw9iLvACyA6rwWBy0hCGuhdTOfrxGL/3/
         UeP+HI17KFYyRHKRprWczBn1rfbHn0L9aTS8j55z46gnQtfXqhi4WoxAryoaak9J625J
         fmyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730233; x=1797335033; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
        b=fB7y3boMmr/uMM9GDziLHb1KU627MgDqbhWbMZR764seA3pEJ2LWfZm/uWzTRDUjjy
         LwDDAwMR7SUvSMU2jZzbZMNVWN6uhkabZ9xoTYH2rdK3mKXlCfj8AorSPA1rJkJbnaZu
         ifRBCJoUwRcTpI+HHsC2rqsC8VLEwXvEvOnsZLDEoBykP7jRL/CTINrd14AxQOzBgGUY
         F+HYFZLfYlhmhfRp79xAiLJJRp/Itpqh+DYiBeRbKvIVKFKuBTsSJMdZa7+6mmMwu+VC
         MHc9yWs6feZlWkTCQPoSPMwcMkNABIbDjWGXe5vCceF2HI0Su6BUVKW2mcr85vXWeb9v
         UGUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730233; x=1797335033;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
        b=FfA+sSDFz4cXHPJofP5JjASe5ULJHvGhyfIsOKzxpxJ9O55AY+sYye38gkqCjnmZv/
         D/mSIeJAa2UbefriZqrql47NI/EAy0drPi6/G4UHclE9uqN2dm4Yb/Tld/2F8rScBypB
         jUYNlzmecOmOBhTP3SBE1FMVTfrRmOLix2sgYHzc4qps6NTPjWqW5R9h6SDKD0ym4xOW
         qTtmzEW9x1R9rs0ryJpE7K8PEbj7PuqBZgrfApAD6wAN3GGnLpYFc/+kULwJAe15phAq
         d8Mw0oLkkR6B+NODR67wm9hmUdcZsfen/jXKhcIEqBqKT0VmH0VCBWvxH5cp1ICCudcG
         dKxw==
X-Forwarded-Encrypted: i=1; AL+hErECSs/OoeH3x1fgqKfocWMb/hQF8oAl+1h6FUljdzBULhglbdfEKiXpsD9FQVahjwF6mSzx7rNljfTCdq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJjSw4Hx5MjacqW3hX90Wr5iKFR6bU/PP1wG82j2iUL4kwshTj
	oItgh6W8pdFpvrLk5xsdpTbXm+Vo5BidWTq8Ha4x27vbGheXlRuqVDLJRPm/3HLUCBSdByXK3cq
	+l1c7GbmXPeqY9HvuHa1YBptZkNCW0TQ=
X-Gm-Gg: AZFdTZdTR3xdgtYxUAudb2MHYLMSyou0GlbwRKFidHzi0lgMsvRvMq604qhF455if3T
	fYXaDsniRqPP4Ihg+rPTu7sa91znv+9v45ioHw0POaihqI2RMyveoAC/H/pkYnv0tLCVrM4vC9u
	1Wut7eGIQfvC7sC/EGNWrRZByRm2dw0UbChhu8QSW2Y4cqRydyZGCmNEsoJftBFBJSNTxO6cgwy
	lRvHZKjMuxkzF+Kd5XUL71Vd0/Lcux8AHV5oYLhrKBJi7KUMLIySwb09hn8GYdKzt7/HKY59gEX
	h2OoKp8McZbHGUezGoWE3BG8aSr5KWpcg/AAdVWx6+Jr7okDl1Cgm2iCGzsJX8S3R3k9s8IP6cJ
	rUDf518SXBqZ4zz35+wzXfd3do8f/1U59CrN9NPnRzvXsvZji6ajY0TdZJl25QMMAPKCWzYrS2k
	HQWgv6EuXIxod+pJSpJU3JYklbP3cyfTahAmv4ifIS
X-Received: by 2002:a05:6000:2410:b0:490:540:f95f with SMTP id
 ffacd0b85a97d-4d430450329mr23893914f8f.5.1796730233172; Tue, 08 Dec 2026
 03:43:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Date: Tue, 8 Dec 2026 20:43:41 +0900
X-Gm-Features: Aa3M54q2jxaHA0Jo0vnNunMFxRVnwhTDDbdg0xiVBtVxXlM8DJlEIW87CfjtATo
Message-ID: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
Subject: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup fails early
To: airlied@redhat.com, kraxel@redhat.com, dmitry.osipenko@collabora.com, 
	gurchetansingh@chromium.org, olvaffe@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000004e5ee606621ddb89"

--0000000000004e5ee606621ddb89
Content-Type: text/plain; charset="UTF-8"

Hi all,

This patch stops a failed virtio-gpu execbuffer from releasing the
caller's file descriptor 0, which happens when virtio_gpu_init_submit()
returns early before out_fence_fd is set and leaks the file on fd 0.

The patch is attached as a plain text git format-patch file, because
Gmail web turns tabs into spaces inline. It applies with git am on
drm-misc-fixes (10e698163e92) and on mainline (36727e33dc6a).

The reproducer is a short Python script that runs as an unprivileged
user. I can post it if that helps with review.

Thanks,
Sanghyun Park

--0000000000004e5ee606621ddb89
Content-Type: text/plain; charset="US-ASCII"; 
	name="0001-drm-virtio-do-not-release-fd-0-when-execbuffer-setup.txt"
Content-Disposition: attachment; 
	filename="0001-drm-virtio-do-not-release-fd-0-when-execbuffer-setup.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxemrph30>
X-Attachment-Id: f_mxemrph30

RnJvbSAyNmI3ZjE0ZWNkOTU5ZmY2Mzc0ZThjNTc5MzVjYTVkZmY4YzY5MjFkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYW5naHl1biBQYXJrIDx6MmFkMG5hbUBnbWFpbC5jb20+CkRh
dGU6IFR1ZSwgOCBEZWMgMjAyNiAxMToxMzowOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGRybS92
aXJ0aW86IGRvIG5vdCByZWxlYXNlIGZkIDAgd2hlbiBleGVjYnVmZmVyIHNldHVwIGZhaWxzCiBl
YXJseQoKdmlydGlvX2dwdV9pbml0X3N1Ym1pdCgpIGNsZWFycyB0aGUgc3VibWl0IHN0cnVjdHVy
ZSB3aXRoIG1lbXNldCgpIGFuZApvbmx5IGxhdGVyIHNldHMgc3VibWl0LT5vdXRfZmVuY2VfZmQg
dG8gLTEuIFRoZSB0d28gZXJyb3IgcmV0dXJucyBpbgpiZXR3ZWVuLCBhIGZhaWxlZCBmZW5jZSBh
bGxvY2F0aW9uIGFuZCBhIGZhaWxlZAp2aXJ0aW9fZ3B1X2ZlbmNlX2V2ZW50X2NyZWF0ZSgpLCBs
ZWF2ZSBvdXRfZmVuY2VfZmQgYXQgMC4KdmlydGlvX2dwdV9leGVjYnVmZmVyX2lvY3RsKCkgdGhl
biBqdW1wcyB0byBpdHMgY2xlYW51cCBsYWJlbCwgd2hlcmUKdmlydGlvX2dwdV9jbGVhbnVwX3N1
Ym1pdCgpIGRvZXM6CgoJaWYgKHN1Ym1pdC0+b3V0X2ZlbmNlX2ZkID49IDApCgkJcHV0X3VudXNl
ZF9mZChzdWJtaXQtPm91dF9mZW5jZV9mZCk7CgpUaGlzIG1hcmtzIGZpbGUgZGVzY3JpcHRvciAw
IG9mIHRoZSBjYWxsaW5nIHByb2Nlc3MgYXMgdW51c2VkIHdoaWxlIGl0cwpmaWxlIGlzIHN0aWxs
IGluc3RhbGxlZC4gVGhlIG5leHQgZGVzY3JpcHRvciBhbGxvY2F0aW9uIHJldHVybnMgMCBhbmQK
ZmRfaW5zdGFsbCgpIG92ZXJ3cml0ZXMgdGhlIHNsb3QsIHNvIHRoZSBmaWxlIHRoYXQgd2FzIG9u
IGZkIDAgaXMgbmV2ZXIKcmVsZWFzZWQ6IHRoZSBzdHJ1Y3QgZmlsZSBhbmQgZXZlcnl0aGluZyBp
dCBwaW5zIHN0YXkgYWxsb2NhdGVkIGFmdGVyCnRoZSBwcm9jZXNzIGhhcyBleGl0ZWQuCgpUaGUg
c2Vjb25kIGVycm9yIHJldHVybiBkb2VzIG5vdCBuZWVkIG1lbW9yeSBwcmVzc3VyZS4KZHJtX2V2
ZW50X3Jlc2VydmVfaW5pdCgpIHJldHVybnMgLUVOT01FTSBvbmNlIHRoZSA0MDk2IGJ5dGVzIG9m
IHBlci1maWxlCmV2ZW50IHNwYWNlIGFyZSB1c2VkIHVwLCB3aGljaCBoYXBwZW5zIGFmdGVyIDUx
MiBzdWJtaXNzaW9ucyBvbiBhIHJpbmcKdGhhdCB3YXMgZW5hYmxlZCB3aXRoIFZJUlRHUFVfQ09O
VEVYVF9QQVJBTV9QT0xMX1JJTkdTX01BU0sgd2hlbiB0aGUKZXZlbnRzIGFyZSBub3QgcmVhZC4g
RXZlcnkgZnVydGhlciBzdWJtaXNzaW9uIG9uIHRoYXQgcmluZyB0aGVuIHJlbGVhc2VzCmZkIDAg
b2YgdGhlIGNhbGxlciwgc28gYW55IGNsaWVudCB0aGF0IGNhbiBvcGVuIHRoZSByZW5kZXIgbm9k
ZSBjYW4gbGVhawphbiB1bmJvdW5kZWQgbnVtYmVyIG9mIGZpbGVzLgoKU2V0IG91dF9mZW5jZV9m
ZCB0byAtMSByaWdodCBhZnRlciB0aGUgbWVtc2V0KCkgc28gdGhhdCBldmVyeSBlcnJvcgpyZXR1
cm4gbGVhdmVzIGEgdmFsaWQgdmFsdWUgYmVoaW5kLgoKVGVzdGVkIGluIFFFTVUgMTAuMCB3aXRo
IHZpcnRpby1ncHUtZ2wgKHZpcmdscmVuZGVyZXIgMS4xKSBvbgpkcm0tbWlzYy1maXhlcywgeDg2
XzY0IHdpdGggS0FTQU4gYW5kIGxvY2tkZXAsIHVzaW5nIGEgcmVwcm9kdWNlciB0aGF0CnJ1bnMg
YXMgYW4gdW5wcml2aWxlZ2VkIHVzZXIuIEl0IHN1Ym1pdHMgNTEyIGZlbmNlcyBvbiBhIHBvbGxl
ZCByaW5nCndpdGhvdXQgcmVhZGluZyB0aGUgZXZlbnRzLCB0aGVuIHJlcGVhdGVkbHkgcHV0cyBh
IDQgTWlCIG1lbWZkIG9uIGZkIDAKYW5kIHN1Ym1pdHMgb25jZSBtb3JlLiBXaXRob3V0IHRoaXMg
Y2hhbmdlIGV2ZXJ5IGZhaWxpbmcgc3VibWlzc2lvbgpmcmVlcyBmZCAwLCBhbmQgMzIgb2YgdGhl
bSBsZWFrZWQgMzIgZmlsZXMgYW5kIDEyOCBNaUIgb2Ygc2htZW0gdGhhdAp3ZXJlIHN0aWxsIGFs
bG9jYXRlZCBhZnRlciB0aGUgcHJvY2VzcyBoYWQgZXhpdGVkLiBXaXRoIHRoaXMgY2hhbmdlCnRo
ZSBzdWJtaXNzaW9ucyBzdGlsbCBmYWlsIHdpdGggLUVOT01FTSwgZmQgMCBpcyBsZWZ0IGFsb25l
IGFuZCBub3RoaW5nCmxlYWtzLiBPdXQtZmVuY2UgZmRzIGZyb20gVklSVEdQVV9FWEVDQlVGX0ZF
TkNFX0ZEX09VVCwgdGhlIGZlbmNlIGV2ZW50cwphbmQgbmV3IHN1Ym1pc3Npb25zIGFmdGVyIHRo
ZSBldmVudHMgaGF2ZSBiZWVuIHJlYWQgd29yayBhcyBiZWZvcmUuIE5vCm90aGVyIFZNTSB0aGFu
IFFFTVUgd2FzIHRlc3RlZC4KClNhc2hpa28gcG9pbnRlZCBvdXQgdGhlIGVhcmx5IHJldHVybiBw
cm9ibGVtIGluIGl0cyByZXZpZXcgb2YgdGhlCmZlbmNlIGFsbG9jYXRpb24gZml4IGZvciB0aGlz
IGZ1bmN0aW9uLiBUaGUgZXZlbnQgc3BhY2UgdHJpZ2dlciwgdGhlCnJlcHJvZHVjZXIsIHRoaXMg
Y2hhbmdlIGFuZCBpdHMgZGVzY3JpcHRpb24gd2VyZSB3b3JrZWQgb3V0IHdpdGggdGhlCmhlbHAg
b2YgYW4gQUkgY29kaW5nIGFzc2lzdGFudCAoQ2xhdWRlLCBjbGF1ZGUtbXl0aG9zLTUtMiBhbmQK
Y2xhdWRlLW9wdXMtNS01KSwgd2hpY2ggYWxzbyByYW4gdGhlIHRlc3RzIGFib3ZlLgoKUmVwb3J0
ZWQtYnk6IFNhc2hpa28gPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+CkNsb3NlczogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwOTA5MDkyODA1LjUxMzVEMUYwMEEzRUBzbXRwLmtlcm5l
bC5vcmcvCkZpeGVzOiBlNDgxMmFiOGU2YjEgKCJkcm0vdmlydGlvOiBSZWZhY3RvciBhbmQgb3B0
aW1pemUgam9iIHN1Ym1pc3Npb24gY29kZSBwYXRoIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcKU2lnbmVkLW9mZi1ieTogU2FuZ2h5dW4gUGFyayA8ejJhZDBuYW1AZ21haWwuY29tPgotLS0K
IGRyaXZlcnMvZ3B1L2RybS92aXJ0aW8vdmlydGdwdV9zdWJtaXQuYyB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS92aXJ0aW8vdmlydGdwdV9zdWJtaXQuYyBiL2RyaXZlcnMvZ3B1L2RybS92aXJ0
aW8vdmlydGdwdV9zdWJtaXQuYwppbmRleCAzZDM1MzI2ZGQ5Li40ZTMxOGNmYjAwIDEwMDY0NAot
LS0gYS9kcml2ZXJzL2dwdS9kcm0vdmlydGlvL3ZpcnRncHVfc3VibWl0LmMKKysrIGIvZHJpdmVy
cy9ncHUvZHJtL3ZpcnRpby92aXJ0Z3B1X3N1Ym1pdC5jCkBAIC0zNzksNiArMzc5LDcgQEAgc3Rh
dGljIGludCB2aXJ0aW9fZ3B1X2luaXRfc3VibWl0KHN0cnVjdCB2aXJ0aW9fZ3B1X3N1Ym1pdCAq
c3VibWl0LAogCWludCBlcnI7CiAKIAltZW1zZXQoc3VibWl0LCAwLCBzaXplb2YoKnN1Ym1pdCkp
OworCXN1Ym1pdC0+b3V0X2ZlbmNlX2ZkID0gLTE7CiAKIAlpZiAoKGV4YnVmLT5mbGFncyAmIFZJ
UlRHUFVfRVhFQ0JVRl9SSU5HX0lEWCkgJiYKIAkgICAgKHZmcHJpdi0+cmluZ19pZHhfbWFzayAm
IEJJVF9VTEwocmluZ19pZHgpKSkKQEAgLTQwOCw3ICs0MDksNiBAQCBzdGF0aWMgaW50IHZpcnRp
b19ncHVfaW5pdF9zdWJtaXQoc3RydWN0IHZpcnRpb19ncHVfc3VibWl0ICpzdWJtaXQsCiAJc3Vi
bWl0LT5vdXRfZmVuY2UgPSBvdXRfZmVuY2U7CiAJc3VibWl0LT5mZW5jZV9jdHggPSBmZW5jZV9j
dHg7CiAJc3VibWl0LT5yaW5nX2lkeCA9IHJpbmdfaWR4OwotCXN1Ym1pdC0+b3V0X2ZlbmNlX2Zk
ID0gLTE7CiAJc3VibWl0LT52ZnByaXYgPSB2ZnByaXY7CiAJc3VibWl0LT52Z2RldiA9IHZnZGV2
OwogCXN1Ym1pdC0+ZXhidWYgPSBleGJ1ZjsKCmJhc2UtY29tbWl0OiAxMGU2OTgxNjNlOTI0Nzlj
OTQ4MGRjNDU0YmU3OTZhNzEwZmM2YTQzCi0tIAoyLjQ3LjMKCg==
--0000000000004e5ee606621ddb89--
