Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404976;
	b=so8yxuZrvBei9EI8Rgp3M1YbnO9vWVRDCVlR1CKuCQHtmP/93DnmggE+h5/6zZP0Wg3a
	 qoSE/3wP7z1AHf8UwZCsofVQ2yx8KPuyx6R+zMKrVhNcANBCRk/KyaceCdWXX65OjOX2O
	 RdBWwcJoTqL6lCGd84Xv5nVDmCc3BsOBjtzG+J6u4cv2WmKwPcUlbgq0/8t3K/loLho7x
	 3D4JfYxF5UxEUgh2eTXDFmEsVXyk89bkbJnoUu2PmaPWJC6UlJPo5Q+MPH7Zzk1/+SCdr
	 2Vk59ig2GEhxSHecweuvBFJO2M9aGuCeYuLK8CRYtQlZouf/7hN8BVg6hSas4PTCZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=03mReN5gtu7p7ZpVdFhnjpFC/Cz0ZfGvKq1ooGkcL+0=;
	b=u9ms+ErYv2n/mwUeWGJtl5bQsk3WR42k0SSRhiGNiGLfmCMb/gI/53GuH1UN8mhJ+X6D
	 2bMO040RZc48m2smFlVE34SMlN5jCsKG6SiDCSTt7ipt8Num1baOWptUtfIB/yk50S9e0
	 m309XjLnKDZIqChkVlqK8GJocivBn8x1vEPz/rlAaz+Ym3I8e47uQJ7/UTW3kTXtp08zs
	 W7CJmvUMg89PgrQyVvxPlhWUnBdqTitUN6HBWxdLGQ8tKmuQyj9IpURKokWUOWNaD9paC
	 XIBxVErqpYqijGL4zSv75J1qrrK1Kgwy/KPi3y8QkcGNPM0UxeKrGppgmDDxMdyQVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+4kwZtX;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82792606A325
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82792606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+4kwZtX
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so5148082c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404976; x=1799009776; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=03mReN5gtu7p7ZpVdFhnjpFC/Cz0ZfGvKq1ooGkcL+0=;
        b=E+4kwZtXaTf7x9XJohPMsf0DUxWE0vgjs7CPrQwoiZFcYmT86Rf94cKQGJXBlFdjVv
         CQ4CGZqT8IVPoqL8jaN+hSxe+NNFvIxt2JFhNkqbBvRd4u3S0/n7i3ljYPZnho/Ctw1R
         DhFb4o+vqGaJMB87aZcbev+aosjPSq9n4XbZsNKhZotS2Y8BP+zG7SpwQ2IiENxvtWYl
         t7YFKB/DK4pthGQWVVbCgb9wzdT0JMXFHurSTZwYP+YXMNHJdGvYJNXYihlP5VSAxfUi
         KtLMqAKLNi5bbQqlUJursGSsx2Je8gb/U2ErcNw7GLMFk7qVRW2g8qROkZ/CXFlOtgAa
         +0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404976; x=1799009776;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=03mReN5gtu7p7ZpVdFhnjpFC/Cz0ZfGvKq1ooGkcL+0=;
        b=G1hQ1HTDXTaz+p1LRw2htbZPS8N/E9XXKCZBN8W3Cxkv8Fxu+Ia58ghFMW9cUCaKbn
         vtU6ULGP9N383g88NH6oCYv/jYc2Gn6X8JYocwIT5ta6lyfJqjj2ucoKT2kBKo5kgmKl
         8NIsCpdMDqoViTGqfsQEYWxsrX4mm87AqNZTGWQCJScM6r5gQKleOHjR9yirGEwFH4fz
         kkwc49mN1O4iBprwT4foRDDp5ht/G8pGcLroEIIWF7G1luq3S5+QVyboSyQFxRzOUqFT
         1HqQ/7EBSct4RUbV6bGGNgwlj7UGQ0byDD9NfqKQM7FKxOSQY4Fu8XYEpXF7byHG+1lC
         Vmvw==
X-Forwarded-Encrypted: i=1; AL+hErFDj9k4t9kjWrhUfu/sauYiA39AGmViFMhAmMbfZisPmwoQu+uZTT3CdAwK+zmvabV4XnMalNiWu0/Ncyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt8J267xeGND+QsqnAcqUfSkPybpk7MIXYjS6lM4ID9egVpxFA
	x1Xo1GxrzpKJofjKrUt7lKFFeENQXUNrPoGiXSk6J2ZUeYAPr8KK28qZ
X-Gm-Gg: AZFdTZeOit/kmmOcnw4zSdh9+h2Bvo9jKZgl3lC14iZC0MWvmV1WLJy77VRYPdL9DCf
	JiOB6QZRACZxWi6N1ob/zmwyqseeXusl8M4ySwFmorULJgAdNZiZfHKGc6ZAxoJXGlGCjuiKAHc
	Opv50ouXd8IdIs68+VJEKb558V5AypETtvsDhqiADc7PRUiUTOkOJkL4+E20OC6MEzcUTUVL1iG
	qNLeHRz+emZMkfNpekPpgGXosnUTT4at39KoQa8mQFUokmqRw5ldgxLnnlStMRLLRz0JNHPUn4l
	4/5rb3+FqwLC5sDzCetPXxlZ0l/T2LuMUHYZTInQEp+8V1pKC/mDj5iIbhqO1+4qD6FBxOGE/ig
	K1nW0ZYepWv7ewDGuM4OWNLNcYwuN3ufprqBGtHj/xb35GteoF0lKzZz2AW74QrdWBPVUtDwvAF
	bjApRv6BjpXEbafrgcn0V9WpoJHjhqvCaK0+tE2FxF3u3tBAdFuMhnvE8njKqrH1ortbbia7amp
	ha6fs927GRaiEdlJ+rbkwx0eezrVmkzW/iESWhaMe267glhfXwFhQZjpclj6iFB10GzKNgBYt5+
	g5znCAvp93WKD757LiDwZ9Y5itZvShU1cTkO3GGpAq6uz6M9AUhIUNcA6UMh9G2aZLX0M31Rh4Z
	mYFXGRTqHcPiHbrg=
X-Received: by 2002:a05:7022:b14a:10b0:1c2:a14d:7ebc with SMTP id a92af1059eb24-1c9b893ff26mr16601209c88.21.1798404975608;
        Sun, 27 Dec 2026 12:56:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm80803231c88.0.2026.12.27.12.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:56:15 -0800 (PST)
Date: Sun, 27 Dec 2026 12:56:14 -0800
Message-ID: <2a121a9e37b02e000155c68a5337a1f0@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: 陈震奥 <huocaijiasuo@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: hideep - make version and product_id attributes read-only
In-Reply-To: <CABY3jGavztU-4+p+dnWLtQiYC84HgP28uVC8aLineh=QRyz=ww@mail.gmail.com>
References: <CABY3jGavztU-4+p+dnWLtQiYC84HgP28uVC8aLineh=QRyz=ww@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Zhenao,

On Sun, Dec 27, 2026 at 04:13:50PM +0800, 陈震奥 wrote:
> The version and product_id sysfs attributes only provide a show
> callback, but they are declared with mode 0664, so they appear
> writable even though there is no store callback behind them.
>
> Declare them with mode 0444 to match their read-only nature.
>
> Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
> ---
> -static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
> -static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
> +static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
> +static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
>  static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);

Could you please change update_fw to 0200 as well? It has no show
callback and should not be group-writable.

Also, this email was line-wrapped with tabs turned into spaces, and it
did not make it to linux-input@vger.kernel.org (vger drops HTML mail).
Please resend v2 in plain text with "git send-email" and make sure the
From: header matches your Signed-off-by: name.

Thanks.

-- 
Dmitry
