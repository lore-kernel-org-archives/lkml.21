Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492664;
	b=BGQKzxlN4gdrI3LrduxX+Lo/79L0OjqensT2LbcULeBFYWjiARdZa364mRxdS0iVpKBc
	 cFd/hFGMMpldw//eUjFYN9/MaArQD5m1RIpylV5RRambwwsTBvbgfjOlhw0Q0zq0JjlpD
	 ytwMmABVxVYIyx7diCTgRUcvnbzu8BXVVMlW8j0fAi0RKHHsbg1NKNlunK5OdOT30X26P
	 vRZnI6cEe9P4YIgTiHwX+Cw84Xy+H76uqCmPswECUb4ajZqPWB0IQzSxKe+cPG+rIFIgq
	 vIOwCj9kxnfa8i2xelFvrv3TI0d8FeGmOQwTGSgnj1F+KmhuCyHGwQN8LBH1DiaXV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492664;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=+ShGLG1sIxXuISqAH6i4biIFcsUlH/zOFipyywo+QIQ=;
	b=XYx+d1DQfTBZsD5gUnntOwyNljVy3xVh11xrQHsYtkYz+L3cM6/6iOERWdvyGGkJ4/Mh
	 LmNjaHAdOOUNMN0LKp/E2um63mtcIDI2MDLNBek2TDjRKzu09Stdqpxv5JqM9eOcRHfIk
	 VL81pX7SCmvZQ2ZIZ56JZa/tY6BWr+zgrlBKYzWa9vpsRDI+8ErGdQse81+TbG/rDPz4M
	 e2xgbGq1A3/iPD2X8mAxIZ7rBh8oNpfZKAZQKUfxgpf9aFHAxrAI8Wg6aZ3ceU8vv+m/p
	 Qg+neihPVeNbmPc/f85ZN8j/PfxNsIuZz9hQSmYB3VZIIIuznHCDIjE98xZwD3uhRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=rAPShldW;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8315F606A31F;
	Mon, 28 Dec 2026 21:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=rAPShldW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=+ShGLG1sIxXuISqAH6i4biIFcsUlH/zOFipyywo+QIQ=;
	t=1798492663; x=1799702263; b=rAPShldWVn/nw+W3p9oDwH07H7oAyeO4vBxIsjzPViKBIX+
	u+vNAGMjAgze4J8v+6fGINfNCW8jyq//YYEpZGuFFQ5s2fhmaN6K5qx7aiBYHGPvH8EM+RoXIpg5I
	AL0Schz3MtMteLlBJn02rFaBNrFVqXj9+stOnhJ77LfRcWPI5ZRB/aBQlOKTNe7Xzl1I1rEb+KeO8
	yERtX9FxQE765J/ZVOzk9cefYXCNVoOCBoKmgxstMuzfZMltFMqrhsRi0Ts0hRJebjf2sLEF8le3e
	WehSkHGQ84C1ksnWentIlVfuwO2jgVdc5lEa3GRaukE20uxlfr7sH9sjKYjSRwkQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiI67-0000000F47X-2XjT;
	Mon, 28 Dec 2026 22:17:40 +0100
Message-ID: <5ad8421609574dbc307a713a24839e484fa0e6eb.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v2 2/2] wifi: mac80211: fix debugfs
 use-after-free after interface removal
From: Johannes Berg <johannes@sipsolutions.net>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Benjamin Berg <benjamin.berg@intel.com>, Miri Korenblit	
 <miriam.rachel.korenblit@intel.com>, Ben Greear <greearb@candelatech.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 22:17:38 +0100
In-Reply-To: <b995d4c4db66baf7cee2a124c4c988a9edac030a.1798465182.git.julius@bairaktaris.de> (sfid-20261228_144005_503799_0913F9F2)
References: <cover.1798465182.git.julius@bairaktaris.de>
	 <b995d4c4db66baf7cee2a124c4c988a9edac030a.1798465182.git.julius@bairaktaris.de>
	 (sfid-20261228_144005_503799_0913F9F2)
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

On Mon, 2026-12-28 at 14:39 +0100, Julius Bairaktaris wrote:=20
>  void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata=
)
>  {
> +	struct ieee80211_link_data *link;
> +	struct link_sta_info *link_sta;
> +	struct sta_info *sta;
> +
>  	if (!sdata->vif.debugfs_dir)
>  		return;
> =20
> +	/* these are all below vif.debugfs_dir */
> +	sdata->deflink.debugfs_dir =3D NULL;
> +	for_each_link_data(sdata, link)
> +		link->debugfs_dir =3D NULL;
> +
> +	list_for_each_entry(sta, &sdata->local->sta_list, list) {
> +		/* it doesn't follow a station that moves to a VLAN */
> +		if (IS_ERR_OR_NULL(sta->debugfs_dir) ||
> +		    sta->debugfs_dir->d_parent !=3D sdata->debugfs.subdir_stations)
> +			continue;

I'm not convinced poking into the details like that is a good idea.

Maybe we need (another) lifetime review of the whole thing.

pw-bot: cr
