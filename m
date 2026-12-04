Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417578;
	b=PUT1gstIZPIGK3U4s/Tj1IgKW+xDUR7SgOoR5WXujQDiqfbgbzkQxEJV21P+sn1xI8yl
	 7zVmzmGrenRY9yNpizV9quvbVF+Kib7CdPv4t+rxFbPXgXldXWRdvRKY0EkXjATiY93Rj
	 TMjyWOABf1JVaQ1F/iddtxkE/yHWJcSTRD4lFmU9FCd33KHvM+0QCjYj9zwGgja/86KSy
	 ZjK+KyHnYMUg1psfErS12G6+Smk7eKBmOgWd5WEWdXdUR3WkhgA5kki6erL5psG+JkeqR
	 WFrAxS/t14KXBmPfuvENhUebBwKlTCMklFXoPYs6JT1ZZ9xVCdY8shcO1kc0UjtW+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417578;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=r8QoHsOrU5DLncMXSOIxd9JFb74yBriq61UhlatPziQ=;
	b=OzKVjZ6ntA6HeYAHo6NRXzR2ltH/FyVUdNvAeKdbTh2wrhypG/nIqx15Tp2vhP4z26Wx
	 bkgD+QRc5fhCfwNGhXq16RjmEAOmegEXVsdcLVzBsBrWwXHSw7+IJ1i0GUuxkZT1FV0xO
	 3azjeR7EhBT6eZ+qPQGUYgBtvY4dBldwbqiOx0Lb4H3KwAqyptTLjoFQKfitw7mFKGAp9
	 SD3V8FNf/W8Ze/l8QlkNzMKhVUy3JO1XhI5ec+YkbjgygLm9qD9DE2ugj0tp+kSL3IqeU
	 7AS9XzbldmNjz+T3g5m/qjZXi4e7QyaW/NpuENitKcFltgZNlNQe2Afu3YnFloSukeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kae2VPsH;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD33F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD33F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kae2VPsH
DKIM2-Signature:  i=1; m=1; t=1796417574;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:peWY74S/9lXdlKfV8OjKBprXBQc6
   5FGO+N8Za2cElGYpQ2EsveGGiB5hycZqhAymDtujWinF73bzzyBJomnlsmQpXNWQqhpZKvEiLw4
   MS+kCoMcAT/bLLIfw4/k9RJO+fNt4amoGRUyWXtvFWc9u1HII5/OIYtWo5tDBDcJE1jGqw2coZE
   c36spgwd5me3pSLzRtLhzA/Gdxxzokf/igDIvuDAL6nbRXszhhxaV3iWNrnBwregoElZOFuALGP
   +5OwZvRpHX+glYZ3pHRoC5n2ah3jchcPJQV6Raz9TSjUrp818PjiICPiac1kLrQHP0hqhOLJ7Yd
   hFEijkko5ypelQ==;
Message-Instance:  m=1;
 h=sha256:
   FImAYJhke1+TnpTBh7kmiKXKhix/kylk52dQOvlB+0g=:
   mVLAs5RU9JyW7fxk9huFMzlq54Vxo/Y3cR8jvX8vrw8=,
  sha512:
   Eu11vc6p/fbAYFRp/qRGPEW9sYO8Wmqa6q09Wh/7thq6ruetYcgNyRpMjejjYkz0TKAARCbZsQ1JbzL/iTW9QQ==:
   SVwHXtRrEorYOd4+Q1LdHi3qMHQFsNsySXK/VgNb6uBHXNK+VvVgPUfU2miyz7CaHzKo9jenCy/xKbYP3bJbmA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796417542; x=1797022342; i=w_armin@gmx.de;
	bh=r8QoHsOrU5DLncMXSOIxd9JFb74yBriq61UhlatPziQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=kae2VPsH7uqiEoURPhb4rFD9HEIf5vw1vIxj/FkiWe5Q5p/bk2N8n50giBZfAfmG
	 4etc7uVwndMjFNeYtplhE5e2gw7r2qeYxlAHJz93rez/0EEVIWzXSaRDvnDW3I3Qg
	 ABsy7PBThp0PijKp5BN55oOeseJlqf4zuVpp2h+hTJR/JV73ErN3A+2CdDY+eK3RX
	 MpcRaVr5byJbdRR0my/KU4WIvvpIL7S49DBqT/jG6ijWiHNT0ErgcvQRnD/GRmHyu
	 49WPdzRznbzYK6GvUGlFU4pGjTrB7vNkE26NpUR0qz+13tS669hd5EXAbmU5fSth9
	 Wyi+zImrStJ0/ldyXg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mwfac-1yNqfv3PMw-00rN2q; Fri, 04
 Dec 2026 21:52:22 +0100
Message-ID: <df41c6a2-4c09-4582-80a7-5880b183a743@gmx.de>
Date: Fri, 4 Dec 2026 21:52:20 +0100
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
Subject: Re: linux-next: manual merge of the drivers-x86 tree with the pm tree
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
 Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, Mark Gross <markgross@kernel.org>,
 Jordan Brough <jordan@brough.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
References: <axLgHiAOH-r9fH39@sirena.org.uk>
 <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:759Louwo/9xk67dYrLTN1SB8s47tlXveWaXH1e6AC2BjQGazlEA
 Ag7VsKm/UrlX2Or18V9yRPqK7v5Qgry9SxsNPLotOo0df/vqmsH8T80fPcETVJV8k8zOG4S
 qgjcjEUd7+gAIK1RRe7ijsfESfmjUo0WOXsspJZk7B59ijIJsIUdxYYS5NRXTnWmxIUPoiE
 GT0/Q/gU7DiKIb3V/dTCA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:l4e/IWVHhs4=;REJg7AGQqF7ikVVn/y3nUd37xUN
 6jE+adJGDM2b+XPOaA4Kw6mbJfu1nIRCoH6BqjQgT/a2/mdZ8jdIoKxcHgt/mTu/kW0jHnQjM
 F8f0BuEqhfRpSk5f/H2uW8CELLKZn4krrJBShSOdURZzluxZ8A1o2TPxP5WokuQ35XovLO47b
 ntxQK6oaCV/38fMtHMtHPn5vYoNWcLbXsdgznKfaFZJULXUh7rOpGoFEkCkThuBR2qDczPO4x
 6te41ZrVoJdBO3N2PYMyZmDABDH6Ql9F6XVwhrykbtZWj4aMAZx3CBzRMG7mK9gYg/F5mK3nq
 6S/2zZr+htFTkTF8WWhtCL0wBUuQN79cvClWUV2tiW9xairYvKM8Lb657AeWWkAjTxImVyqLX
 MhjWeKUgsxdoTnqYT4QLgH0hAY7fVQtLXXtq3d6m5EzCKvMc44flGBNzOMYgTXmuE6IP35goc
 KotRatHITTd2y7Qsf+c8tH6cQQrleLhcI/eyn7zk8t7zvg3JSf8qhMZjD3a0/0PcHkKDma0yU
 tKJDpuHL2nj8OuQtKc/6nCVg0sWlgId3m2nNryBHT1LuQskOB3fQXL8Qc/qPOHyxU5zFx0aC9
 sZ+a0wnnepk9+7YdHoQ8HjDS++swEMzjDNZeucIFdEG2XbMKMuLd2Q2eoq0u5aeihtvgxZ/j1
 AH7kJJqgQFMfVIcd+p46MIQIYgUEqGf0ykBguuw/FVGB9nVu952bAcHSGdEOp0+MSPdGqzlog
 4n3eUQHlFjI53fwNkcl/unuKrR+faijikR+yWSZejCzwETxgK7qZ3r2egQ6cQpEW8zFZ/y7FA
 pEFY5pcYIFME4OL26MowlYitFCjDmGa3/9hYXcc354373a8pAQ/OqHMSHFxZ3jHcGU1uCSv6Z
 4ImYZHY76tk2GmBZSlwGwoCZrkPA4r3+pDodOpA3Ke9xyrh9Q+X4X5DVr+StkDSlalwyxuqee
 RaTLBVcJHfjJx1Vlt1eTEOJpiYNB+v+hEP0SCTfTnzh6fLMJvZQx64rDttT2P7iQfkHpg8WDY
 YZz6zecSSoDbyRjxJlEyGFVSoPVVte3xiqV2rmvzatnZLfZcAm1fIS/UMOLdGnKZebIAVCdxt
 dcSRooB5KemJZ6f1S1SXKLXsvnOSmwpHncSkyVwgSUuG1OnI60QTGy7bFHhdS91EoE/HJ8SNE
 6wVUYIsyEIqchwjoME1UwtDZxI3wxDAwheJd8aMD/RfSIg1ptzVbVQVJrVZtRhfNyyMm0uiEa
 Sfa5lLlFtEsEu8hD4XRBK8tU3FBoIOOKgYbKDhib80R45n7BxbiMaGcebAZqsgSPZJ4uUZxNV
 2axch2oPvl9DRkeiU0xSq4SwMRiLephikQHeH4sXwCk3F/3zufCTXhsH3P8pYwP+cGyFIT5tB
 Nrvj0A1eFHkFy6qhAcPdFayiukBUo4EvMzGPqKf/f0AvR4IG5rxt3tiys4+eCcBtnYIEgfQk/
 n2ZJnpxjk1ggJKubBp4emSJObcKxnDg6CkWYsv1emW2JD0F1g7GbtIuHpDlTrf/7WLiEQsLBP
 ANaYi/BcuoUXJ8sRdV2aULst7ucmrViBrTVgoT+5TKrbfWkMCGK+1x6UKdFd5AdwuWDsEs/uS
 m2nmWfpSoe3zxAaSCtfrUbTWqmhdfqlqUnzPD+Fns2AryDVYd4gTcVcEQbu+f9p+GH6rv7lAr
 SysC6q31vpntxWTAOhlAvRHA/8omI+yUXNLKY4RLnbxoYukLKyAMFNRhQ8lPFI76bmpsV9kkU
 yz8KJpCB37C4LJ+NMuwb6+aWAgzkodLf8tki7piI7yARaATEbqU+0cz5LmMsz8ac7htVYg+7r
 so1CCqmRM3IsafhlNh1aR4y5xXZL2vlH4xr5TS14Wivl82BSrSDLEIerRRYawE99i4XQSTugO
 hZImSfK9udnAJGbxWFU8zBoV0yRGbdWQzIgeSUbuw6T7oeTBVS7hiIX9+xQj0nzw7mV5yihOC
 c0X7cNVDJD2U06b5J4lpItIbU9CyzhSWMooqmwF8KusTMf/CzTdlSQ+bAvPF4frWM2LPiwMpC
 nVDbNPvolh6MG9k2yDJdEleRomZkQtmnE0GnroZdNtxQTmuD0XiMJpjRQ4OKNRsTTID3wL4s0
 mhHC0WY5Q0PpBf7WLltN2uGaBFzYmX75LEhW5fWZwq3+4EVs15Fzlnw/UFFfq1gs84ukJZR8D
 nTZoTKIWL47d9fdMTituHesTPCRAaVaHL/cDgwMM+H0+kD2OzCrrnaUFSrBxEqpXQb8uZ9k+8
 evI7y7ldiInJ1u1POGnnb0ZgwEo5VUHcb0l+7CYzcIQ2IWJeADk3LConBykhhX+r+iGc0whGd
 P4dH/M5DUGXIXRnY7PLEGEJhrDKtXxaud4VetSkCtYviFa+sY62Q5sB6IzdxU7jtvo1JXJ57o
 iqzqbmJ9sMCLr0Do6Hdc0tJZtD87h4z5gynSXGO75el7/ZSiRutkQhmbcV23VeOQCt72fVzrK
 l77B0IEChvhw5FTyIYF1zt9HmEtyds0NlE/Bl6OgJ8izngT8A1pV2+ULcrkC2OFzRi3ZOHV6c
 O71K7LSwS1BjhPp+SfFoe6HblAk+N+HByUlXEl2YIr0m2JugJ5sX5s/KhQGSqBnomkXF6VRT4
 rAmnrucVMJFQ7hajTGRqi7GMv74t54ld4afUuHT2VBqtd3Db0J8bqYYP/2s+ju3bEgvyc/mbr
 /ijwbaumdSPLrcZoTbL/h8O3sJQpb6K9xRHso6yPcQqQ2ICCX6QpkHEUjJpmHYx1Yg/dV2RJC
 /cbcUmOkvz76Uvt0mE/mAB5U4DLBJvue7y3UKhKpNJXS7qMJ5JQcGPdaUgm6yzVRw075r0ZoP
 YYxGaNIbbSwwFg7hOw0O+qdEQm/ryurQJrWiapXUgKua6WXNm4C5X9vJ15YzCr8Wz9frmDec2
 I0AGZ4e4s1hhQa8C6s8ZzP3c7LHmeug/tmC+2tzk5iUPJmGA49GHKlzkcHK1okq0zFhRKvoTP
 z3NSYPbFxYDAjqg8+gAt7aYFmoTPdpWxC9bto449z/NmvgG58au1wDwgn1PQgk1DuMZbd3RX9
 nndNGtuiVC310oZ76L+Jju4gP4cbUcndkTSxlFXJhSsvv6vfVcMMLomOxrqi0CkjRu2+hAi9F
 YodrrtuJAjDwZymaADT/2bwzkJZ6PHu4Zqhi5W/troDiGbt+oEHdUFtdnbth6BcL1Nl81ZTG1
 hMJiRdtdUBKdFdNRyrYYyM/Dn1LlOYXvEuaAprd4k8mZW0lEsqumUshWIY9KY9u3CbMQzKh6L
 9VXdPLA3U02aafwhqs4g3vdl4mpZLtY7z8bVvqrtDVvWVFkA6rE7pRDs7aKlEqW1W1wIExw9f
 EINSVeQ8NfzPkhGLpkGxtlYQn0h8tzU/x+V8b1NWytmiXmXwkZJhPkra6XKzV+6bm7GnalDpv
 +s3M3Lpn9uq05t7Vq4SgYc7c88Af2nz8G/f/iUs2bEgk1Wu8aiHCZMV6jaizUwE1m9kbd/N1m
 VuRKKtm293jpDIZJOn3cLro4lck9YrBMSwMuG9eQOtj7NWG7dEykRV0XYVB6h4xF6mFmAJWSy
 mtRT3HEgUEsWpE7VEpsfsZvD8jQUCcBgBZh4KTc4UZTReNZ+latpUbsGH1t0UzyGAv6b8zv/S
 Zq6k4fOGPhtFiu106gbUNvg6DKI22PHHMXudWRqVWY9uf77wD/ScV1yjEtClX5Eji49VnHpPc
 LsYxvEZXf6HP3IcvgLqKQcCUQuhqP8PdsJZ4ABHRk1vMZSO8ET2ah3UyqPJ0IkjKAU16ENK9I
 digfrvtnCt5otq/+yKJV6CsSwRdTi1+izjaMjja4S3IWA90C9acKNv5Bqvif5jy4ljiTImsIk
 FDXXkkz0hAseNgCmP+huTgS1ozL17rYOYu7NVT3TomhyF9f2+1XUKQWU5V8fZf2S6h9nrZkyo
 54uuR40YQ4K2JEpNZynC80kjbgwDn9LH7cQ/68Noa2NlwBOcBmvIR4NQG8AgTpY4CxRfbTKvz
 eZktpJaC1V45Z5iVvM+eQ9gDL4EYOH+x8h7qvED2vbQaxP9iZY4C4HDyKkRmiXGeiZSdBFvNA
 416lZg/KtdtsiXqXK+EvTCRs4B20bizG9wpNsVyDv0ziLaNfb2M8WGO007p0Zu4oOMsyltfCj
 PDe/nUGK2DjHnmi1db7OpHUYVx2VgvEUWCFPJQ5ULQWDCzBrMS3Fvjak42hWEQ2XWmwNHjNsS
 EJWe4E7idhGMddsdpF6LkkvvJMRhwOq2o0+Y+cleNqUOBi1rxS4cZPzgLCznrd+/nYRoZx9lF
 6xbs4W9Mi4HPzPGGzRQ8JrfLbVFZR492FrJo3TbjWrCOLEXRz9DqPHkwcHzLKyW0IKyPdC1vj
 1l76+P3XEaYRLSW54hoHb4dDzHxzNfVyS3k9EEalMK1XoLzsHAgIWgIkqObRGjR8vZ3nHzSCK
 1jbrcBFV28eW1afBv8pJruGJdeuySW6COwLu0EwNLIFkfn9zdoKgp7Dd61O7zv8hbHLVNsw9q
 7vUvnl6cYfRzO3noKFejgJTtnEPU0Eg43lG7qo5HmxqOWDCcx3hjXagoIAi21QBfmKBz1jrUR
 cqu02TKVzaqLMvON5LdtdWVpSJfaUSHTafcdwmm4U+iJiVch2Dese+QR7ct42+J29iLv4r90Q
 NFAolC23908iXSXJCC2c/KQGUD9exrpMvtolr1Kq2EFI5Po2tjDODcHo3XoqVLbJYw24+7dQ3
 q4mJAJ12CZP/2fTCQHAqfmE3pKvWkGfU6s/Hw+mNu1PQ3lUaLEi1inZwb+cmoKf5MUoEhEtUs
 CgWrkA5fiTsALt37S2jEHXgPgIciICwKL3faVYPsQ68LmAUJuiNhVVlxaflCDWPE2/JiLpFcd
 5uEwORqEdt1JBKxzgKaUyQzPz9gFrV22MoxUUYXaP6UErklsLOySrQJ/pKHJP6kp5xSL8TwhV
 bbJE5Gqk2BhKnVXWfgZ1AkruzBs7r2arAX19mkfryjBfbK+thO1xfE5QOTCUTSpC9R+g3JHqQ
 IiNXqtpdJDeWWSyqaa6ztdK2UB0FEUW4TkhFhj4Fys0Br8eRAtrBY9iT70OtgI5lcMi/RWvC+
 gs6XbuGeskCyMY8z2oR6Z5LZYEz9nDs9JLzAwW2s4M5XlsWJKGD80xKUuW09IgxTYCcmQkrAb
 JIPZ3DjkOx01hojR4a842l6EMnZxgnpYy3Lov7iutR1oYoehDHoQXmuYRj7F1oKVQVTZtsFHT
 b4HKV27I6/xGlA48v1apMeXB7qnPqRVqG3mAptvILHXv2LRmkLO+i2s6EqGQ9CcB/bloVNT1I
 oWojquWaIhy5CFVYlZTipO5IiOpJfXDlSrnUkjiGT/K0SbiJ5N7zj0T+V+4lCgzY50CUBQrOP
 +CabI1ZpZ10OWUG9k5cOc0ZHO5dfAdp+uPHTzO5yH1F1hFJDgwpajVZj438r7Y/ig2p91GgA6
 ODIcPJKnL6Mz+vjWDMdZwTnefj/KtuYcTUESEOYm2vfE+zmjrPqie47Bh9oqdpMXNnRq3ONZ8
 gs5DA9bLWCkMb21HdM/X+VPadEQFdFcbzVryCLZwn9c0RCx2K3j+XURj9IrwPQDkJ7tIQRi32
 KXH2yluYjhN42JCJFq7VY4UK9PVuHceb/W9swwVH/L17Um9yBXMvjN2vsepfoEM21wHDCJcMX
 Tp5eWN2CITUooLFdckaR3p4qgOkNnaCUWkBSSfQGs1sbVXse+yZdH4Vp62WGXvhIlcpj+HICA
 WGMwXL/D88ZUPKtn2IsyfgVhzdlEXlYwfMhXulUNuOGVEoTQzLzY6mE1hRjnNqX3Ju6z6LThV
 0Wjk7YOFFIgbUkxoTERJRVOlWAmKVRTM6uqBArRdmvzwy+oZAArqlw7mzz5L5e8deOtKYAT9x
 3Xxm4jq3nseenPtFypuNJ86ohlraJxUarRCeyfN5KsUDBN6KJ4+YEUFfyY+OFQJ3flcUGz41v
 WGHdr2kPjyHd36aJdx1RIrhNyW07F4Y3+/1HkvHnvgW3CUxjpp86N3bMc8YA3G6/NuBLsw3fi
 dYC2guGVsGO6C/M2MYCZjq5KRESr91fs4cmp8cJjol++c2tCMscivQYsv4WIK0mII1V4NzAkA
 ZrD5lFZpChu39sT8MFpaWdYgXEM+3pQtg4sJZgcn6paELySLEQ06Q3LfhwDuBF87wOehwpxQb
 gCmSE+TFX4AerVAShA1oxpYDw9MoAOyzgduWFybOpKS26PdocgzyZhE0usRxZwvEAwpsTlop0
 4fjXbd2bJr7k9oQNYILxljiRv8rdSRN8+Ow+0ypZIPT1e/4TEfd2MciLY2ADo2XtCDl3Ss/YL
 Jxkp46pmsS5CrGeaFj34pqX4vNAl7lBkZvGQcdJALt7c4kzARGJwRcnuZIu2EznMLHuim/v+v
 EiXSM8iPnR7ivBNrRXg8QO5bAFDXIW5EFICvBkjYnwgZn/qPtJcRp3Byl/Cwc1c1YzT2NYDRe
 ix0Z2hHSFe25GjdnFT2MIB77u0UJqcnBYniCLyr3xHqxOvjrBkaNeiozmkuLbwSyjDC6E3eLw
 U4I7MHmo30MItmRfGuGMB5B+nyCxeiIiPtb42zDuBYaSvnXrCdAEiuWEsWSeOYNl2LEKS2+YD
 n/CJxwsJS02I2foDo6ELJadJvSDvEg1e+8eHIl01GEGUknlUIkEicYkpQxhLqEJVot3GIs6FI
 8rIXqF3US+3S4bhByAdcB7OtL3p52stwsHSNfFQvtHq63MX4z6neGEYdRg2rNNbOhjPYxFDCS
 DqXoRaNcZrt/JrwmQ5fGjpKGESMt0/Wm65PDstoeP+1Ymuqlmaqgoeeiksej1Rkj4F0f4adoH
 VDp84Akk0owFOWf0dGFIcP+cIXvr1/e974zMQTUS/5m2ht15JMMlq4ULjBKcEQLjj7VTq0yTn
 lUCIRxtxXqsa+2cXg1d1e/lLtuKZq+CT12UoBndpSOmK/nA/7FYpT/XLnL8kcoIBGCg3Qtuws
 sfsZf9XnFmsCGxxM5cu85IZCCSWf3KiwYqBpfGcJG/eCOKAUBZcXmg5gO0ybl5GNKBs5GaH/A
 jx8xg7K83I0O5rrQr0c5uB6dm/BfNPE5aV97PXK1Zfq9oeIw+QrUGNer5DdfhJwOba2LxfOdS
 7kEoyOl8poHQtKFKRTtSpf07J6mFva9f6mtaM9b9+C20v01zqGemox17DjtHaAaucswWYvv+0
 JEHEpaJtk2loy1Q7/RwDrGgLMAqvrdUb0T5RGHn+vkFcIg6J52pCRn6vBfCaJ5Gsdzq/1WRqa
 A1JlB2TAp4nQapLxsQFfksoUhCKmnIj8NWVH+fVmWFXHQLTjtGpHftNVvHFb8oB1Fa7dwnW1J
 51WZlBCkRqijJ20cXtAKtbxNSM2ErjREoKCoLJvo0JX6I5c0zd6syToacTqKG7/bdPks6oMgJ
 GET48WngP/iTq8k2NCah+KswA8Bju7jWsAgBQ==

Am 04.12.26 um 16:50 schrieb Rafael J. Wysocki (Intel):
> On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Mark Brown <broonie@kernel.org> w=
rote:
>>
>> Hi all,
>>
>> Today's linux-next merge of the drivers-x86 tree got a conflict in:
>>
>>    drivers/platform/x86/uniwill/uniwill-acpi.c
>>
>> between commit:
>>
>>    e8303c339ce44 ("ACPI: battery: add acpi_ prefix to the battery hook =
API")
>>
>> from the pm tree and commit:
>>
>>    006fc2bb612d6 ("platform/x86: uniwill-laptop: Expose raw battery cap=
acity to userspace")
>>
>> from the drivers-x86 tree.
>>
>> I fixed it up (see below) and can carry the fix as necessary. This
>> is now fixed as far as linux-next is concerned, but any non trivial
>> conflicts should be mentioned to your upstream maintainer when your tre=
e
>> is submitted for merging.  You may also want to consider cooperating
>> with the maintainer of the conflicting tree to minimise any particularl=
y
>> complex conflicts.
>>
>> diff --cc drivers/platform/x86/uniwill/uniwill-acpi.c
>> index 0aee0219cf0e1,e2a6a704e942e..0000000000000
>> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
>> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
>> @@@ -2224,7 -2269,12 +2269,12 @@@ static int uniwill_battery_init(struc=
t
>>          data->hook.add_battery =3D uniwill_add_battery;
>>          data->hook.remove_battery =3D uniwill_remove_battery;
>>
>> +       sysfs_attr_init(&data->charge_full_raw_attr.attr);
>> +       data->charge_full_raw_attr.attr.name =3D "charge_full_raw";
>> +       data->charge_full_raw_attr.attr.mode =3D 0444;
>> +       data->charge_full_raw_attr.show_const =3D charge_full_raw_show;
>> +
>>   -      return devm_battery_hook_register(data->dev, &data->hook);
>>   +      return devm_acpi_battery_hook_register(data->dev, &data->hook)=
;
>>    }
>>
>>    static int uniwill_notifier_call(struct notifier_block *nb, unsigned=
 long action, void *dummy)
>=20
> Thanks for taking care of this, the conflict resolution looks good to me=
.

Why does the rename operation add partial support for charge_full_raw?

Thanks,
Armin Wolf
