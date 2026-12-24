Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128194;
	b=npqqkYzvl/VkFvItqg2C1+wH/VD7FeknJav5MOEjnT2WTqlVtvtI7LVArqEP2SKx1fPR
	 C4s0GEvN0ZaewWRy9xeJG9L5M4MyZujBQiycr2t8+VSQxRE0Edpmb93e795C/q12aGfqe
	 Ug+yUiPtXu+D/1QCC/wuLflGEiDR7+UThFW5Z2hxHHCAf1/emST/MIfr8sxEXN9zTPZKX
	 OuyxQIi0Bju6Hre0pdGw5P2mC2QWBfqEhvZ0BE/0Xt4OLa15TEVnQ8n+RhzRNIAfZEHRk
	 JNHkJtTmho2HC1qa5eVdv+YG2AGzDU3K1qjfo6XAaZgFrXypKmey9SCCRRp/q4Xrfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128194;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lZxHi/E29u45tHJJKl80MZbLbE7uTF7YglWM7oFw1BM=;
	b=zV2UPAmY73n2Nbuolo+dBlzbaxkdd5mGJ/cWFWis++yGukcWb1Mam8TS3/1YHAIxmppT
	 SDbvPJALpWODKxg1445CKodevIWhp9JutcUzKSdRKh0qxhL9VCXhTsjEqfnAqMjyGPbT/
	 j2sZpQ0//uwoB0lrk3GPak/1Je/c5AkngWlrbwxaeYj+OPDxoZ6hw9sYMMBLpi0BU3Rut
	 rWkmGER/fiLljdKfn7yhsJe5JDaKCs7XkCi8PdzBi/KlI4/gfRN7+v+79CYNP/wvCmVqh
	 FWCM5sFkaFEV272XICQsKPm0GbHzANlhVee9RJ2HXp0DRyJnOwPu7xAKPJTzGiq24Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DGR/DAXX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BCB606A31A;
	Thu, 24 Dec 2026 16:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGR/DAXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E5D1F000DA;
	Thu, 24 Dec 2026 16:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128193;
	bh=lZxHi/E29u45tHJJKl80MZbLbE7uTF7YglWM7oFw1BM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DGR/DAXXBHwIh8UFuilyZWpRrq8oP370VUSKuml0spcXIx6GdW5kb4RxlzKNqO3Mq
	 6ltZX1xdxIlbLepIQiPGWjL2rC1E/QnMx6MYdIdVJixF16lb1vFMyudqhSXQIf6PmM
	 zXM7VtMqPsj1G4/y4SqGHD8rbzAPuhogDB8DKUWXNPQpW/2cyfpPtr8qt7qF/G64zO
	 pEJm3Bwn2V98qnbtEIamjuf5EjlDai/BAhS79XYxuklwGF/FbVbeXqj4Rmu0AWHrYk
	 PaovLRvEJ8N6w+dpgLA9b5OhMpNl+mqdsNr5ABeGwjNp538O7dGDeXgZnsy2hdIL/D
	 4qdoN0s4vY56Q==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 63EC53E34925;
	Thu, 24 Dec 2026 16:03:10 +0000 (GMT)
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
Subject: Re: [PATCH v2] regulator: qcom-labibb: disable OCP IRQ while
 regulator is disabled
From: Mark Brown <broonie@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215-b4-labibb-ocp-irq-v2-1-2cebe432aeb2@proton.me>
References: <20261215-b4-labibb-ocp-irq-v2-1-2cebe432aeb2@proton.me>
Date: Thu, 24 Dec 2026 16:03:09 +0000
Message-Id: <179812818956.962067.1837538421615360033.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1370; i=broonie@kernel.org;
 h=from:subject:message-id; bh=mCLzd0le5ZMfH8Uz1DjLlV03gC5mtZbpVHYibsTRwtQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1neyeXH7J0XstokPKy2jDlmldDCpqu22OckjOvGPAp
 jafV/NrRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZi4c3IMPV8dcbLSxPvuWb9
 lZT4/X51Ufrk4I/2k653+iRvPeBXf5CRYUeLTdv6yw/b+Hdc+JVWX1R2QaTr6/KmFxckdGM/Fbd
 GMAMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> On PMI8950/PMI8998, the LAB over-current protection (OCP) interrupt is
> configured as a level-low interrupt on VREG_OK (REG_LABIBB_STATUS1 bit 7).
> Because qcom_labibb_set_ocp() leaves the OCP IRQ enabled across regulator
> disable/enable transitions, VREG_OK drops to 0 whenever LAB is disabled
> (for example when the display blanks) and the PMIC continuously asserts
> the level-low OCP interrupt.

> +static void qcom_labibb_ocp_irq_disable(struct labibb_regulator *vreg)
> +{
> +	mutex_lock(&vreg->ocp_lock);
> +	if (vreg->ocp_irq_done && vreg->ocp_irq_enabled) {
> +		vreg->ocp_irq_enabled = false;
> +		disable_irq_nosync(vreg->ocp_irq);
> +	}
> +	mutex_unlock(&vreg->ocp_lock);
> +}

There's a sashiko report on this which seems worth looking at:

  https://sashiko.dev/#/message/20261215-b4-labibb-ocp-irq-v2-1-2cebe432aeb2@proton.me

(and some others)

> @@ -192,6 +228,14 @@ static void qcom_labibb_ocp_recovery_worker(struct work_struct *work)
>  			    ocp_recovery_work.work);
>  	ops = vreg->rdev->desc->ops;
>  
> +	if (!ops->is_enabled(vreg->rdev)) {
> +		qcom_labibb_ocp_irq_disable(vreg);
> +		qcom_labibb_ocp_hw_disable(vreg->rdev);
> +		vreg->ocp_irq_count = 0;
> +		vreg->fatal_count = 0;

How do we ensure nothing else is running while the recovery worker is
running?

-- 
Mark Brown <broonie@kernel.org>
