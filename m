Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987034;
	b=e/EYSa9FdUu2zGcnup7Q/0/L/jamUp6WFwH4OnV9XDm9NWpgRUj8ZdDP2We0D+EqDnn6
	 jszQF1+Vc/n0s/DVgU9C7iLvzh+t5zRyRuZKumWzIAJ0dEhYQ80WrnOjlUCtKc3e1HsZf
	 8/vhpzD0udL6LQ0VBgIcCZ20SXoaLxIKoLrCD7VS5gHc4uqFOQOSX517osIOEEa/g/KZY
	 Xi9Q72Z1MgpzPi6uJcDn4H0PXcoQf8u1bnU/Zly43Dmma0al1rvy8ZmDUjtTDe6v6esfv
	 EV31u7tjVeYf2fALgD6eiF+TzLqJyFTi0woNb5SRq6l3cja3UxLJsOjW9pSVre2pJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987034;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OtHY6VLvBidh7WCiDjBQ6ki+h3fj+R7AmS+LWpVQhv8=;
	b=ziEfcBCpycYjo8/kYEahww3RZq37DQvwW//cgIMzOJ/A3LGKfzj9I3rvDoWuxC965jB8
	 w4+T+8AWYCcsTA13D3RTA+ptYOLr+NuoUxmO/Q7lakAeqOGNLHJ1FELqMAmKTBUUWCxqN
	 nboMhZbxYyJlr4ezN8hyn8E1pt/QySVTYezhYZT2Js2Dz2LQCmyd1B8FRNELJFK2Hqi5U
	 DXUp4r/BaFz4VBjHlfLqfMR3aHbVxEUZDrQeQkTKTCqSG7yMyxkyl5rbpUc8PFtsQ/5Pu
	 TLgFjlwK9nnKQJIjCjVJEaqjIisxjnqkXtb/C74AC70E0pxXpB2m9aqTJSLAC5osFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=VcCk0WF6;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82AB5606A31D;
	Fri, 11 Dec 2026 11:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=VcCk0WF6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=VcCk0WF6T/e3OH/S3P84KtSc7a+yGR5Rl/BOCS2SQEtRERcFQTXUj62p77EmAJFcrEaQZDMLgVNuB
	 6lLCyqni18kjnGb4hLRcr+vSa8yfMgqtWpMX88mXeslt6DVfAoQNtG6v8Yve5YWIrq0Ao1sE3ezm/f
	 rJ5hYTSlxUnrj1Ew=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b1bd88c4c4-b3582;
	Fri, 11 Dec 2026 19:03:43 +0800 (CST)
X-RM-TRANSID:2ee66b1bd88c4c4-b3582
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b1bd8844d3-b1f03;
	Fri, 11 Dec 2026 19:03:43 +0800 (CST)
X-RM-TRANSID:2ee16b1bd8844d3-b1f03
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Eugenio Perez Martin <eperezma@redhat.com>
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
Date: Fri, 11 Dec 2026 03:03:28 -0800
Message-ID: <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com> <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 08:57:19AM +0100, Eugenio Perez Martin wrote:
> > +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *arg)
> > +{
> > +       struct virtnet_info *vi = arg;
> > +
> > +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> > +}
> > +
>
> Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?

The driver doesn't keep the VLAN IDs itself, so it has to walk the list
in the 8021q core with vlan_for_each(). The callback has a different
prototype, (dev, vid, arg) instead of (dev, proto, vid), and its dev is
the VLAN device, not the virtio_net one, so it needs the small wrapper.

> The code explains itself, I'd remove this comment.

Will remove the comments in both patches in v2.

> With that,
>
> Acked-by: Eugenio Pérez <eperezma@redhat.com>

Thanks for the review!


