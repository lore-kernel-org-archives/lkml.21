Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048972;
	b=nTjbYVuOH9/Nartr7/W2sbcn0ZNvT73oIyj5FxN6+OJPEhDcHNJY82z5YXHx/WYWMsUI
	 92rtBE8DT+X5fFJvMtWwoJOzV1tpxoNuvL4n7LkGaf6oRtB365QqZC1bo7k2/f4d9Q4SP
	 rnVRlJ9Ewypp/lyZER/hjBVe+YqVjwGXNoGfGZ8LhiJLZO8HDWkN0r/gIMZhTQbmEDyVi
	 uTtcpxH1T4L4i8n36XMZDpelV8KxHXK82R2wLrw1kG0/HMBaWMcB/Lljr1CgM/WLgyMdo
	 kwzHsLlzc5BoYHdTBXqAIxBcpAnZfN5XSYwOjmdktyvG0lb34QdAIgp+v5aPMio2SBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HeD5+1DgfbxaTyoZxFCcDndyk3VqFu2eI2l9mR2ZXKs=;
	b=U4qcUMxdPm6iGFRJ78Xk1zbanNXbgTeipwvWYPGqcQG/lzzOqlQj4mq3kOY7D3vDJ4/i
	 JK4Au/gC5VPU8xpdZ2Gu3wYzArBgIZiuRaJaoVkT9YnB3M4EEQqGsUdOGUYKPir5sjDQ6
	 w4im3bcCBidv8UYs8AOYfRL4LJDOn90ddh9dVHSXYCLksmXsBbeUmY6PahdzjWi4Gfdgt
	 BHhkQuQ+8kp1XkZl9wpy46ASAscFttwNL5qn/8sRbOxUoCwduWjSavi/AAu++pBsYS5Jq
	 YAe2Lq/zrNLwF1bDyLgMWkkqZX1oo4uLUplzm/NNCPakjHrhcqxqeRLApJc7vKskQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Zeix476x;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCCD606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Zeix476x
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2253110eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798048971; x=1798653771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HeD5+1DgfbxaTyoZxFCcDndyk3VqFu2eI2l9mR2ZXKs=;
        b=Zeix476xLbmzjT3I4tmm6jJzLcszFRuKt9lHYx5p5zuOeQmc6B8tEh6a60WPS6iRSm
         cPyWoVaVk54a/xm0KvHbedjulMLuzuXh/ptR1+k+0VV7tPaCJd5Xw0oPa70sA86SczMN
         HnrS53IyeqUBhRX70T4eXpYuM4tvuw5FyZzY92eIp0gxdOG1YW+x6VND0Kk+aTg97VSU
         LyZxpJFYocltHTcPnefTR70bl4ZDmQ0oNlTx727oyHe/1Xc9eQJ2QYYLHHMD3P1wGUjj
         cwo+MfV+xLmwVrbJvjKAcxsnR7J5OBbB1F4e1imwdEWjlx9x+E4RBjGesT6DWeO08vMu
         PLrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048971; x=1798653771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeD5+1DgfbxaTyoZxFCcDndyk3VqFu2eI2l9mR2ZXKs=;
        b=D6zH8C3arRtoFZL9TAtHQflkavIeazN6h497Ecadsc87ub+wPzJD0al6r26NmgtDsz
         PzIRih1/vvoRBCEkpjWXpkFhNMqmOBU31LVRvIpQtqOcrgBfn09FhmBNHUKQjAfyyuY8
         kyFpONRfNkk6rKh2Vc3H7TmqJB3v7uv4cUdxnL6y9bzPzMLWhl0eNtm8oJZ0+m996DPo
         A4rSbXrd0q6cAeg01c8vpFQ7mA3iEBxEW2d1VXRBn5Oqaz6mw+QsuJgEFpP8lOC0IVfW
         8St+74P3823I7wQ4zNxmNTCaCJGfk3XLFqLuVlZ0s8ezm6WtWmxIXrTMRskPLm8MAGaY
         wLpw==
X-Forwarded-Encrypted: i=1; AL+hErGLuPIwPV+w+cP4PqOVuDmp6DrKPSGSxBZvNL+GC1T8tBulOvipjBC5E9NwbVqSun81okj2f/uFki/+JyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB93ZKRhvAjYqJS+aDuQRt5xNQoGCTR138QUeISjUyfeTbj8Pn
	LI3QkvNdS5i4WJtv5aowARkk1GdiZexrJrLMxyHpujbGPrUzKVKMB4Z+Xwk09EUJGz0=
X-Gm-Gg: AZFdTZdCin5o5aaaXtZizJOuBc8/VRB7KUvDrj5rt0zKHjYcXaJ6c52B5P6zjxtFPrG
	gsMTK6Pj+jVWnyiMbTHtxCJZ+iqqRalJc3e7dlSc9WD+jl/cVStDe4iGUoboitaOQJIrVaM7uQb
	Oho415p4fQJIKMovcanEw+OABlO7T1ay4c9T+QdAzI4ORF+aw7ocU5DxLDoseOHaHXyw6pR3P1Z
	vrq2V/Asre+sIXKzhpWDTJGeGGY7dawAAHxqTfS7Aila3yWBQ2a3ImdSH0VkN3f+HFb9whQWioO
	FCij/MfLrXLsWtA9xQNhuu9MHkIwnMlXm8kmVBBe+rb6mU0nYDdbQwqZ5hFH/utlPEMgOA+jOwp
	uo2O1UnFjrl5cvnYQLpak3jC+RLfLrAH1NUGgbzP6L2ma5My2a8qlkutgd4ltWWlupMd7BzZuWd
	9Cf6PNi5gwoVUOlyHUEpOO0R9Lf/yjfYEwqTHL2dkm4DDS+mCBul5tuul82Z8RwgIeBCtjEjDi8
	rx7IGZzJTJeLVt9iuX/NLP0l8xQ0+sbcDdetOdtv+7koLWnbrjpbaPdOmSB5r7nuvqIUJkt7XqF
	HO7ic8SbGJka+sPSPkQP1Z5FjRu14DD8iusYGvwY0FyL1sv7IWzx24Be1cQy2kTlUUgJmICoMZ6
	HoDEJunFHpSGux1iB
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr8019945eec.6.1798048971107;
        Wed, 23 Dec 2026 10:02:51 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm13399689eec.0.2026.12.23.10.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:02:50 -0800 (PST)
Date: Wed, 23 Dec 2026 10:02:49 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Dmitry Bogdanov <d.bogdanov@yadro.com>
Cc: Mohamed Khalfella <linux-nvme-bounces@lists.infradead.org>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH v7 03/17] nvmet: Implement CCR nvme command
Message-ID: <20261223180249.GH724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-4-mkhalfella@purestorage.com>
 <20261116084540.GA3655@yadro.com>
 <20261117000348.GD1670230-mkhalfella@purestorage.com>
 <20261117093819.GA15533@yadro.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117093819.GA15533@yadro.com>

On Tue 2026-11-17 12:38:19 +0300, Dmitry Bogdanov wrote:
> On Mon, Nov 16, 2026 at 04:03:48PM -0800, Mohamed Khalfella wrote:
> > On Mon 2026-11-16 11:45:40 +0300, Dmitry Bogdanov wrote:
> > > On Fri, Nov 13, 2026 at 07:04:17PM -0800, Mohamed Khalfella wrote:
> > > >
> > > > Defined by TP8028 Rapid Path Failure Recovery, CCR (Cross-Controller
> > > > Reset) command is an nvme command issued to source controller by
> > > > initiator to reset impacted controller. Implement CCR command for linux
> > > > nvme target.
> > > >
> > > > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > > > Reviewed-by: Hannes Reinecke <hare@suse.de>
> > > > Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> > > > ---
> > > >  drivers/nvme/target/admin-cmd.c | 76 ++++++++++++++++++++++++++++++
> > > >  drivers/nvme/target/core.c      | 83 +++++++++++++++++++++++++++++++++
> > > >  drivers/nvme/target/nvmet.h     | 13 ++++++
> > > >  include/linux/nvme.h            | 23 +++++++++
> > > >  4 files changed, 195 insertions(+)
> > > >
> > > > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > > > index 5710ae53eb83..3df9db454db9 100644
> > > > --- a/drivers/nvme/target/admin-cmd.c
> > > > +++ b/drivers/nvme/target/admin-cmd.c
> > > > @@ -378,6 +378,7 @@ static void nvmet_get_cmd_effects_admin(struct nvmet_ctrl *ctrl,
> > > >         log->acs[nvme_admin_get_features] =
> > > >         log->acs[nvme_admin_async_event] =
> > > >         log->acs[nvme_admin_keep_alive] =
> > > > +       log->acs[nvme_admin_cross_ctrl_reset] =
> > > >                 cpu_to_le32(NVME_CMD_EFFECTS_CSUPP);
> > > >  }
> > > >
> > > > @@ -1629,6 +1630,78 @@ void nvmet_execute_keep_alive(struct nvmet_req *req)
> > > >         nvmet_req_complete(req, status);
> > > >  }
> > > >
> > > > +void nvmet_execute_cross_ctrl_reset(struct nvmet_req *req)
> > > > +{
> > > > +       struct nvmet_ctrl *ictrl, *sctrl = req->sq->ctrl;
> > > > +       struct nvme_command *cmd = req->cmd;
> > > > +       struct nvmet_ccr *ccr, *new_ccr;
> > > > +       int ccr_active, ccr_total;
> > > > +       u16 cntlid, status = NVME_SC_SUCCESS;
> > > > +
> > > > +       if (!nvmet_check_transfer_len(req, 0))
> > > > +               return;
> > > > +
> > > > +       cntlid = le16_to_cpu(cmd->ccr.icid);
> > > > +       if (sctrl->cntlid == cntlid) {
> > > > +               req->error_loc =
> > > > +                       offsetof(struct nvme_cross_ctrl_reset_cmd, icid);
> > > > +               status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> > > > +               goto out;
> > > > +       }
> > >
> > > cntlid has to be validated against the configured range of the controller
> > > ids (subsys->cntlid_min <= cntlid <= subsys->cntlid_max).
> > > That will allow CCR to work correctly on a distributed target.
> > >
> > 
> > Thanks for the review. nvmet_ctrl_find_get_ccr() below will verify
> > ictrl->dntlid == cntlid before proceeding with the reset. Is this not
> > enough?
> 
> No, I am talking about something completely different.
> On a distributed subsystem the controller id is allocated within each
> own range on its node. The controller on one node does not know about
> controllers's state on other nodes, the host also does not know where which
> controller, it just send CCR  on every live controller to get a positive
> response. So the controller should fail CCR for the out of ranged impacted
> controller id to make the host send other CCR to other controller which
> probably know(knew) the impacted controller. Otherwise the host will
> complete the outstanding IO too early.

Got it, thanks. I updated the check as suggested.

> 
> 
> > Adding this check here means if either cntlid_min or cntlid_max change
> > after ictrl has been created, CCR will fail saying the controller was not
> > found. Why do we want to CCR to fail in this case when ictrl might
> > actually be there?
> 
> Makes sense to forbid changing cntlid_min and cntlid_max for already discovered
> subsystem. It is a static configruation. Or is there a scenario when
> they may be changed?

Agreed, there is no reason to change cntlid range of a live subsystem.
That is said, I will not add code to forbid changing cntlid range part
of this series. Such change could come later on or even before this
series land.
