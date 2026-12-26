Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798261277;
	b=MyE+BIiWTSqmsOELPLKifH5Fs6m3c7D3IRw6V2SPtXnxa/69TIz0Ix8/888fRw9wK0eA
	 16TavHJqIVe2YIGac7ZZo1D3DcMTddGPVShHRRoI/GhPkSGeC4BGtELQsjRcGS41WRPnO
	 OxmaZcqGupb2/DWBDSLUzxNJ1BRfJ2ITgsT1LPLTl4YFZEfM9grZoxtnl/mJrR1Br3NHf
	 46kgRkRnUzTqsqWKD7oBA9FzAMZtGmyj+fv4Sjmn8HJEG+62AfBqZiIgNbxBJJm14rLvH
	 uNl52Gd2r0n/+4VoghSjYzsl+uB3EuhQLDcPYl9hqR/JFPs+ZOOnK1x/uLFfwPXn1UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
	b=P8FkdPQrErZQmQm6s7ryyv0j8t7Z1+anEU/mFnVdhx0f+DumSv0+SdIjJAOKR21B8qKF
	 BiqwKx+KTggdVhtp+/jfQTPCimmNqBu8OZ+jbHF/fkSDeWF6GgbMBFnAPzau/S7Qsj+9Z
	 tHpYtXZ60rJ9bUWtp0ys9T9vLw9iC6nJSzQJonEvkAhPBsE020w8lniXrMmJ9U9bUWQ7B
	 3Of8nqKSVdZy0HcXCms0ts3gNbqc9s33ctifafkVg5ycIWN25LSODf4B+w0xpBW9jfGGI
	 W7p1ePJJw7ojlPsobQ8OFB41K8vAlC2MSj1zkx4AaaB69PfI6etAusnV2y4NWTlYXsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P12xsWQt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.73
Received: from mail-lr2-f9.google.com (mail-lr2-f9.google.com [74.125.230.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ADF606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0ADF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P12xsWQt
Received: by mail-lr2-f9.google.com with SMTP id 38308e7fff4ca-3c260d08c2eso21818391fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:01:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798261275; cv=none;
        d=google.com; s=arc-20260327;
        b=LmPWc1XOQ2y9LnCPf2xmbiOnBpm4Z0q0bdanlIWUQAHyjfWUznOUuH2MqYQxrbPwDm
         bIlbEy6e5ByK+tOMUur97adVrKFNKMIgTzA+X30ZLubiCwujcwkJcku/VoC3z8PsmwiE
         jKcGY9f6wv0zxDTfdDNbl/ka6T9b11QW2hEyhPSRpPIB75MRrIFJYHsRt1QL+cl3iBQF
         PwPcjlRqJ6AmW/+vu7yQUbH7tbhdrWHz6n6vqR4UElv2yaXDpnLDx2TPaP2pKlq2PZlZ
         LELalB+wSkYmZy/oVO5rdLjVKpzB5wL/9yhUIqoUF+1hI8V0+TJVXI+nfgCUWKp7N0CS
         vpPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
        fh=jjs7fwTGe7bbS5VPkMu1yzBDFoGjCnhu47RBlg53TCA=;
        b=mjmC1E6ztv1qvMu/y+P9/uX+W9auAaqYmNG3mF+PFt4lD54p9WQu/loF+8Dxif7ldB
         iVM83/3k2KASMzcFWdG37X2Iy/SVa2D8Mgng+5AwOCIOh9ckuUMCPJDv0zn5P2wjV+fp
         DnpngcuDKvIy0M9wumeGz2ARsPHHyxIZJ8FR52JbV5LXaVN9nj66hg3drbVyWz49xeFB
         dNS1wTiUY7OM1OjIhjqedxPZlwFpYehY3+SwcQsAiw3KxRTq7OWo1rPD5pPoSO6QtKut
         LaBSxPJW9LsSkRumSrqVICBlN9GS2n1wLnHIXHgwDC27g1vp8Fa9uP3lD80yFva6hHIh
         9ggg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261275; x=1798866075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
        b=P12xsWQtUSMPj2l9EUAJNMenk+HOyaB6LG4AGAUsALc6D30Ur36JpW1jIb9Vn0LqP2
         rpIb2gkpJt5JdbAwJJh0+W9PCZvt8PIb3hjR4XWQxgb4jaX7Tte1tOislYclbIZ8PX0O
         da7CK7yPZszs23JAStSrvLyWe6YotnS1l8Ei+EglYRkgle/RaAz8VSmBgl+GDbpGRR/6
         wIfl/4ehVt9cblKSS1iza4bXIsatwiK4qFhiDQlEZp3c0bT63V9c/LDrIzOhKm4mla88
         YRFaarPEMkWENa6Jm2HKYcMpjsLvdfZPDsmb0SQKVRDn1OjR3cg3Gt7k+xx6ZycqmGeE
         FIFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261275; x=1798866075;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
        b=mgpUyz84RzgMnOoJopvlV54Aj6DUZ72T9iiuIzWXxPxgcffKsCfWOkp6aJlxkFVx6Y
         KI7sO5/McHwThDz7pVIN/8TXVLJimrpNXm3DhOnnJheNlYThujA+LiXzmy2qi/OomXF+
         zs+1Rxd+g+McRDgzyBPSXtPy73qLvu0egsye5tXhIDkwcr0mONpvFg7/nP8U83r1n1p4
         0Psc9jfO3Xum4blOObfgjKtAM9EuV3VU2UlM5pC5NDyFtwnLxjwtg8NIpGkQqrnNRadi
         Ei6XNeP9SeDcpbBkYCmQpvrCYrpePFQ4pBCkzW3zxtBaCnTv9VZXE4SONg5E6nmmBx9C
         NSgA==
X-Forwarded-Encrypted: i=1; AL+hErGaNF/mrcYhIBFwfMzHIQKNmSMVptvrWcZO9J7cNioYIslFmY8ZcjlBd7m+Sr4hwrIJAfO6DtppxeNER0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF38s5EzhVW0NDqUZNF17fWKMBZC7WMls+mAgGNrc7gYREMwCMa
	m+eqeBl5Uwz5D+bxouPsEPPbQ6JwAUG05/LJb8WKi3m1uOyxKp20kXm89x2+/EA/fWO1HPT5YrR
	mPcKDENIhjvxWpqqRTZySFi1DZys37X0=
X-Gm-Gg: AZFdTZeCVTVVol3kZUAOO5j3kb6xBlJ7LH4DBkdlnzx1YmDAxGB07V64tPDlSjklGMc
	kHVzhOL/FgTZch8y7SThD20UvN7vEMm5+Xp30nxJOljj8CddgEWclnGJiCAtYWPLREMvt0XElV3
	K9+dyuGx9Bsnz50bCLNiJICd0BfZLvgkjPlR8pqG3MfynLUnDZUAvqdFJzJC9zarNfrQO+ZjfBs
	PZLHmuYd9S4zy/IimrT/sGQ3ElSK3rqrPT1k4WlGp/cgfulOcxByjLncLaTP2eJEcvQ0K7YeTV9
	TLxRN+iF8lBSzH1tkyFmFLS9Fw1g1FBRnEx7X1s7q4/IPYwXpIdS6Y0v7+HGLHLNr/zqh2FGorS
	yHPl14hM8plC4cEniCD0XwpAEl9VUk2+v9wPPXjDy4umWLsdi2rGT2d8EVB/g8IDh5RLGf2k1Rb
	pWJ2oWXmMAqU4WpDU2zTdXIFpK32gib/TUsrY3vfcHhDBpX4yXOe+NXGaZA/PdOeDKV9SYwoI=
X-Received: by 2002:a05:6512:696:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c5a3d2cf82mr3365380e87.60.1798261274418; Fri, 25 Dec 2026
 21:01:14 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:01:14 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:01:14 -0600
X-Gm-Features: Aa3M54plVO5TJVEp4yTwASSfmk0a0mlNETD5IZVDihQmuekmXID3CoBmyWxhuCQ
Message-ID: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
Subject: [PATCH] MAINTAINERS: fix stale DT binding path for MEGACHIPS STDPXXXX-GE-B850V3-FW
To: Peter Senna Tschudin <peter.senna@gmail.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Martyn Welch <martyn.welch@collabora.co.uk>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The binding was converted to YAML in commit 74459b0dacce ("dt-bindings:
display: bridge: convert megachips-stdpxxxx-ge-b850v3-fw.txt to yaml"),
but the MAINTAINERS entry still lists the removed .txt file. Update it
to the current .yaml path.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..007805c71f0a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17439,7 +17439,7 @@ M:	Peter Senna Tschudin <peter.senna@gmail.com>
 M:	Ian Ray <ian.ray@gehealthcare.com>
 M:	Martyn Welch <martyn.welch@collabora.co.uk>
 S:	Maintained
-F:	Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
+F:	Documentation/devicetree/bindings/display/bridge/megachips,stdp2690-ge-b850v3-fw.yaml
 F:	drivers/gpu/drm/bridge/megachips-stdpxxxx-ge-b850v3-fw.c

 MEGARAID SCSI/SAS DRIVERS
-- 
2.56.1
