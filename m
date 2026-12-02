Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240764;
	b=Z3eXYi0t90AoRaUY1DNYy5PQ+KZcLeeNOD50vfRiVhQcUdU7iyEEP11Z1018BJefKkVb
	 DF0ooEXSOToG3lBnv4hVLt46msWx/tBbo6cSdS8m0tBDFw+tBR1WuFl5Tctslcu6CiHDh
	 Nh3HhvMmPDeHox92GyarjCKNST9vwe0tW8GcaXVpG0gFTLJNAwULqdyA2MPRYBie/4Id4
	 0cA0RPRwfy/hyXH3bHxs30oBL8Z7mTnlzJeMaRBtOLIJaUOV3wlq4D8FqxaimTytV55rk
	 o+h4spkhcRqiTC1YCrMZdEw8kHMmdCR7oUJbx1nnVwSZC+wDLxqTedTfDrS2X/VH1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240764;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=+ORbBFgwhkcuIQKreeLDSFYXhrDIxwJsN9yqxcLsn3s=;
	b=baikojeDq2Wdm3nfFPLWyMhgQryTEVvo9aS8oPr0jaqnDnaX21kYtLxZpS5JyM2Itx8/
	 k88Mv3gJCT6oUT0BQrmomEVxXB4eYyGpMGO6WS/0Xm2ZqlpRO2EXxrXLjV769esnLQRwr
	 nIJmIGap5PszXf9vVbd4k83ym4zMQSP6palGlVML9x83MkQiWkqDHs7CRWh7vgEjubdwa
	 fTaujjN2kiwzeC9rbFm/kdfzfL5KG8OSQhG5tMFPBALwkbSmQUR4d09tzPWYdr73Vert0
	 J/WCom3P4ddJFb7GYLNjWd6B9Cb9uvHydyjgA1I/HAjevDY5kZQglkL1JgYe+9s4v8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=W9wnUN73;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8080606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8080606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=W9wnUN73
DKIM2-Signature:  i=1; m=1; t=1796240762;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:bwUCsnGGsaE7pQWW2eJbe10wg954
   yxJMLaWqU738bMPFHeBbNl6xrRjgeeW6DL02JHvNcRRgISSy4tic2Es/j+FA2PsQJ83MEtYtAVF
   NgajK9fTPD6aOOX0VHCr3LANJwwUaHUC9Fr8O+rElhx1+SUNR5a7Veym9mgyjc4UnsDsHC/UIgF
   CyAXId6bCbMibBdPb19Cac5WHGe2q5TGLR68/88f4EYvBK5wJUT4ay4q2zJOWXgpvKFEidPNNr5
   b04oCIbo0hR52ztW0n3Zh5iQHE85jDJaLL6PL49aAUKXak4dVMBpDVcD3i5QYJUAO9RK3I3I3PZ
   tDjaYTEFfrFUEA==;
Message-Instance:  m=1;
 h=sha256:
   UMBmssG8OEBxiN8lhdGJ0wfNQVFZAvCmNj+Jv5liDXE=:
   wrUWT8/e5IEFyuudGUFYHbsp0/4yDIakAmWIBZNzTDo=,
  sha512:
   3I4Os/sjUlTyJNgcTFukzfLGSOoc8LUyoT0dLzOB830NICDea1K/HR5j2LV5ZbRrqpwZ4g7hk3yesc0AQBZr9w==:
   6vUwek+6U3AB+veaIk1PrLi97R5pN2cbjygTPXiANu+osZhJEUiSG8noCcQAo1SmHCY0nsJ0dSyw0njnC5opwA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796240723; x=1796845523; i=markus.elfring@web.de;
	bh=+ORbBFgwhkcuIQKreeLDSFYXhrDIxwJsN9yqxcLsn3s=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=W9wnUN73wapvET6fei15FJ4SwcBLoDe+jjiAY1tlRFDkecoyqCXYo854R187/Jxd
	 sWyHpxb8vepN4jwgEOu0IxFlUAGavidO8Z769e0CKOj92T23HDBzSMCwVb8QsYhbh
	 DvdCdxLDP+73Jn3Z6TKy5UYpUXumpQb8R05ojPVHmJquIrXLrr/yOIhEXa90IO+nH
	 sdAXK4vUDRfKvTLXrAMqFQtAzWjxw4OzirV7MayyyeEyqpJHYMdGhap5jq+PSMZcQ
	 zF6r+Aztzzr1KiSp10tXSiRfCiIHrid1Us26sPjxYIm+wrSqJOfAYx62Mik7mtZW5
	 96BF8q73Cih6yF59GA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mhnw2-1y3lEQ3hnU-00iQsd; Wed, 02
 Dec 2026 20:45:23 +0100
Message-ID: <b94e1c7f-72a4-4ac6-9858-2af49bb09e74@web.de>
Date: Wed, 2 Dec 2026 20:45:19 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Rama devi Veggalam <rama.devi.veggalam@amd.com>,
 linux-edac@vger.kernel.org, devicetree@vger.kernel.org, git@amd.com,
 Borislav Petkov <bp@alien8.de>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Michal Simek
 <michal.simek@amd.com>, Rob Herring <robh@kernel.org>,
 Tony Luck <tony.luck@intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>, James Morse <james.morse@arm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Richter <rric@kernel.org>
References: <1795313124-2138932-4-git-send-email-rama.devi.veggalam@amd.com>
Subject: Re: [PATCH v5 3/3] edac: Add Xilinx XilSEM error monitoring driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <1795313124-2138932-4-git-send-email-rama.devi.veggalam@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:W6KsDdriXmm9Icm+C7gKRAnuPoWE7QpsmxmUvhyFqBSZJElocsD
 7D81WAePFwIqT6uchcbYzC5I1MvHpU8FNprQfckCxgrv5zyMhQQySm4Un/POKG2FDfb4FrB
 MTJrI3HqQrVFQAeWSDL/XgTo3pn0j+gw175vtr2P92P4PX1bKC+C1JKmxqXiSl/Hef3P+SL
 sBrJHfJ2cZp3Qwhw5gubg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:EgWwm3zQ+4M=;GWns92YnbzTIoUFD2WgMR1H4BHw
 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

=E2=80=A6
> +++ b/drivers/edac/xilsem_edac.c
> @@ -0,0 +1,859 @@
=E2=80=A6
> +static ssize_t xsem_scan_control_show(struct edac_device_ctl_info *dci,=
 char *data)
> +{
=E2=80=A6
> +	mutex_lock(&priv->lock);
> +	ret =3D scnprintf(data, PAGE_SIZE, "[0x%x][0x%x][0x%x][0x%x][0x%x]\n",
> +			priv->scan_ctrl_status.hdr, priv->scan_ctrl_status.status,
> +			priv->scan_ctrl_status.status1, priv->scan_ctrl_status.status2,
> +			priv->scan_ctrl_status.status3);
> +	mutex_unlock(&priv->lock);
> +
> +	return ret;
> +}
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(mutex)(&priv->lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/mutex.h#L25=
3

Regards,
Markus
