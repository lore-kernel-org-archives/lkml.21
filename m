Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623456;
	b=n27b5PN5w0Vi2jhC14WkhR/ABlgKjTI0XU6tKlrROYqFbCDaCmc5PPrJra1DC2idfnqO
	 lfC4reHrq7PPmNXpGyF8EAdDWHch/coVud5ilWKkHPMxYJSopNf7T/4nloRydbfmkrPxX
	 xAFAFv7dBc6LzanyKyC9VZXDyiKyfSB6zrwi8UPlhEG2DCbbwxTSWViO8/PDFs+l/myJn
	 GrNmu0lSB1yk0J2FUxTfhoz4ebdX6GbhYriqr5pNVIddbhbemAlv28A9RiHyYfY61i0g+
	 50QihaAzU79300mTx4MAMkOotrZGKYkjkty+0fu86T9TKmArR/cXITjIv9haemGs8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623456;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=aDxg3/oVl/aYYuWbvxXaxE8fyaT33VehlS3nikvQxr4=;
	b=A7EK4BHicSUTWqv1b2jzNk4Df6wTjRFhXe7p7GAaK2lhs/6kmppQoPH1706wzc29XYcr
	 84Gb/kuArrkDwuTIUYMa7qGHdDHMbDEt71HazduDq42li/46SQcwJONdf6l86ER6YMV7K
	 bmMhnG4AAATfNoFHBgW9gjeVLPOxO1QKWISqXNRnI9qqMm8rjgsVLe/P/YTQm8hvLJ4CW
	 ynke5sgTzXcA8/qEkXFgcjh6rVjJmvX/H6yQmMW9LYCNWU5gAwkDa4eDCig6iXwGgv90H
	 fnZ3Lg6cnH6IWM8fYeHs1GKsps6KcAJx5dxzCji0eEGFHentiiyP3Tp/HXEgnTprurg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+MELfA3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323B2606A31D;
	Mon,  7 Dec 2026 06:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+MELfA3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D7A1F00936;
	Mon,  7 Dec 2026 06:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623455;
	bh=aDxg3/oVl/aYYuWbvxXaxE8fyaT33VehlS3nikvQxr4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=M+MELfA3jvFOefWTgLO4dqPrcGCBHTNA/GIqR+I0hlO1mK74HY+Qizk+kPlf7yhyA
	 YCk36PU+F95FQHT5E5Y/shn8bl2VC+7rUt6N7RTidkP9Io8Oy+PfhBWUMn1ux7+Ody
	 dDpRTKw8LmrPwXP1/Z3cr+IpD0G2Q+s881swi7GX64rm8Nu7I8tH95uBoXYfWvYZp7
	 CMWKFBqlQeSe/fcw6REZcTsLMFDl2H3djSC5rLVjKWVotGEUzKUwaDQZFKxoBFdEmk
	 VbnjLyG9QDsU681J5HuopCMFduc2CaKb7WNMlQhEzqwj8S5yDok8B286Kn4IXR34sn
	 UW67PFoviGAew==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Han Gao <gaohan@iscas.ac.cn>, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
Date: Mon, 07 Dec 2026 07:04:11 +0100
Message-Id: <179662345195.586375.8520878504877754859.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 17:32 +0800, Icenowy Zheng wrote:
> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> interrupt control registers is in the Nth 4K page, and the other 4K
> pages are 3 individual channels, so mailboxes with different ID behave
> differently.
> 
> As the user manual assigned names for all individual mailboxes, add
> compatible strings for the previously unsupported mailbox with their
> name at the end of the compatible string. The currently supported first
> mailbox, called C910T, has its compatible string kept unchanged for
> compatibility.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> index 0971fb97896ef..2d548abe8fd6f 100644
> --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> @@ -17,7 +17,11 @@ maintainers:
>  
>  properties:
>    compatible:
> -    const: thead,th1520-mbox
> +    enum:
> +      - thead,th1520-mbox # C910T
> +      - thead,th1520-mbox-e902
> +      - thead,th1520-mbox-c906
> +      - thead,th1520-mbox-c910r

Missing users, so this patch is redundant/pointless. See also
requirements mentioned in submitting patches in DT.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
