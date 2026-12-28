Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500715;
	b=hcBaaiO6yPmpdSWLP5kUUedUONtTXYnI30bWN4imRB525s5apzuNihz1YOizvfsSf7kL
	 3qIuosNvyWzhcUmJzdYAhtIP179l+gKTXbQlbXeWASC2JTEogydeJZhIbdBxD6vxBrBW2
	 eUOUWET0QoBgN669aGsnmssmwwOdI9F8hScpE5tjZW+c5BrW+L1ho4G7cgoejdBoNoVqx
	 65IyN24EgA/hwOq7GRqF3omNjOt0awtFo/KxZZ2DjGJTr7Yl7SbFIgmhMZ0TCMBGTBdhI
	 5iWvk6d7ao5tCFD2Ey9D1KOlsqcpO99UZ0kCBmDpbiho81DZugUL2PfItlfD8YUl3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500715;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=gTtuqZSBa3I/B1AHKJQfL4AvCOw4FBsmqstKf50jy5k=;
	b=bDm2WaibVrNU5Sj4UNOWLfOolvg04eXkjkwZO6F8xWb7bb8vJff9i+C6SbvVrIsJCU51
	 KM++l6neipyiawyy0BYX0z9+4Fn++HbsRhcmuJ/1vnK8NDo7X3tBKgxMSXZDWoUPUrzK8
	 AkPlGqmyU91vp88+5isdue4tEJwxn0NZKAVdMW67q3Dy0C74lOnp5NEsuzJxqZLjVmO6r
	 AVqSJArAClMLZ0fm2+wB7RELJ6+CmYnGVTpFInbeEpqRXFU3PCJwkCkRYOUAbayR47WOD
	 8MP+JnlX39KqKzoFI9scwfRc9PTGwkIsKR3gLxeIb0na3Y2Aol2Nz9BrYOPWtnLURvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=bMwi1sPC;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86756606A31F;
	Mon, 28 Dec 2026 23:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=bMwi1sPC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=gTtuqZSBa3I/B1AHKJQfL4AvCOw4FBsmqstKf50jy5k=;
	t=1798500714; x=1799710314; b=bMwi1sPCocW/f0Upyyb2vK4fQjKNA1iLdqqGZPfDNTI6Xfz
	HfD02cHGFrLM3xMqrylxkTC5YqNWincJgEKzVO+xeXWsC0Eic2SG28DfdeJX6MaNKW4Fy+Vym1rZ9
	yvh4mLLhkhAtROwOfBNX6Wrn0fH+vL7sjDj7CkOMOwkaxlkPyK5K2clcc5Zdx3Owwoys4Pvk8+QS1
	bu2oCRUEKj44Zzs6fEYu4FZ3bvDWkUHkRF92UqUIFhRYUlwuio8HDt57BQ+RdGO9i0HwNg8lLecOo
	f0O9r81Qw8tBoh1EY3UlpGxbMy0lFx71d965YBQ6q6MJLww36q47Qrqi4EYl3Now==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiKBy-0000000G25H-3u8w;
	Tue, 29 Dec 2026 00:31:51 +0100
Message-ID: <39b40253f551ac41ce0f9e5db4cec07038833c62.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 16/19] wifi: mac80211: handle UHR Link
 Reconfiguration frame
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:31:50 +0100
In-Reply-To: <20261202-smd-v5-16-1b020be65c7c@oss.qualcomm.com> (sfid-20261202_112928_475178_CD073B57)
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-16-1b020be65c7c@oss.qualcomm.com>
	 (sfid-20261202_112928_475178_CD073B57)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

Another two nits:

> @@ -4017,6 +4033,7 @@ ieee80211_rx_h_userspace_mgmt(struct ieee80211_rx_d=
ata *rx)
>  		.link_id =3D rx->link_id,
>  		.have_link_id =3D rx->link_id >=3D 0,
>  		.no_sta =3D !rx->sta,
> +		.st_info.ctx =3D NULL,
>  	};

That's redundant?

> @@ -5687,10 +5707,18 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
>  	struct ieee80211_supported_band *sband;
>  	struct ieee80211_rx_status *status =3D IEEE80211_SKB_RXCB(skb);
>  	struct ieee80211_hdr *hdr =3D (struct ieee80211_hdr *)skb->data;
> +	struct ieee80211_st_ctx *st_ctx =3D NULL;
>  	struct ieee80211_rx_data rx =3D {};
> =20
>  	WARN_ON_ONCE(softirq_count() =3D=3D 0);
> =20
> +	/* cache the pointer to free it later */
> +	if (status->st_ctx_valid) {
> +		st_ctx =3D status->st_ctx;
> +		status->st_ctx =3D NULL;
> +		status->st_ctx_valid =3D false;
> +	}

Not sure what that comment is supposed to tell me - it's not really a
cache or anything, it's migrating the pointer to the local variable?

johannes
